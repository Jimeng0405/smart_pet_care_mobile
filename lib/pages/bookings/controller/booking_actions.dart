import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/chat_service.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// arguments of SAVE_VISIT
class PlaceArgs {
  // vet , hotel
  final String type;
  // null = typed in by hand (the place is not on the map)
  final PlaceItem? place;

  const PlaceArgs({required this.type, this.place});
}

// What the user can do with a booking , shared by My Bookings , the detail and sitter mode.
// Every method that changes a booking returns the updated booking (or null when nothing changed).
class BookingActions {
  // returns when the detail is closed , the caller reloads
  static Future<void> openDetail(int id) async {
    await navKey.currentState?.pushNamed(
      AppRoutesNames.BOOKING_DETAIL,
      arguments: id,
    );
  }

  // owner : cancel with an optional reason
  static Future<BookingItem?> cancel(BookingItem booking) async {
    var reason = await _askText(
      title: tr.cancelBookingTitle,
      message: booking.type == "sitter"
          ? tr.cancelSitterMsg
          : tr.cancelPlaceMsg(booking.place_name ?? tr.them),
      hint: tr.reasonOptional,
      confirm: tr.cancelBooking,
      danger: true,
    );
    if (reason == null) return null;
    return _run(
      () => BookingsRepo.cancelBooking(
        booking.id!,
        reason: reason.isEmpty ? null : reason,
      ),
      success: tr.bookingCancelled,
      done: (_) => ReminderNotifications.sync(),
    );
  }

  // sitter : accept , reject , start , complete
  static Future<BookingItem?> sitterAction(
    BookingItem booking,
    String action,
  ) async {
    String? note;
    if (action == "reject") {
      note = await _askText(
        title: tr.rejectRequestTitle,
        message: tr.ownerWillBeTold,
        hint: tr.reasonOptional,
        confirm: tr.reject,
        danger: true,
      );
      if (note == null) return null;
    } else if (action == "complete") {
      bool ok = await _confirm(
        title: tr.markCompletedTitle,
        message: tr.ownerCanReview,
        confirm: tr.complete,
      );
      if (!ok) return null;
    }
    return _run(
      () => BookingsRepo.sitterAction(
        booking.id!,
        action,
        note: note == null || note.isEmpty ? null : note,
      ),
      success: switch (action) {
        "accept" => tr.bookingAccepted,
        "reject" => tr.bookingRejected,
        "complete" => tr.bookingCompleted,
        _ => tr.done,
      },
    );
  }

  // owner : stars + comment after a completed sitter booking
  static Future<BookingItem?> review(BookingItem booking) async {
    var context = navKey.currentContext;
    if (context == null) return null;
    final comment = TextEditingController();
    int rating = 5;

    var submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.primaryBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20.w,
            20.h,
            20.w,
            MediaQuery.of(sheetContext).viewInsets.bottom + 20.h,
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  tr.rateSitterTitle(booking.sitter_name ?? tr.yourSitter),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                SizedBox(height: 14.h),
                starRow(
                  rating,
                  size: 40,
                  onChanged: (value) => setSheetState(() => rating = value),
                ),
                SizedBox(height: 16.h),
                TextField(
                  controller: comment,
                  maxLines: 4,
                  minLines: 2,
                  maxLength: 1000,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: tr.howDidItGo,
                    counterText: "",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                SizedBox(
                  width: double.infinity,
                  child: smallButton(
                    label: tr.submitReview,
                    filled: true,
                    onTap: () => Navigator.of(sheetContext).pop(true),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    // not disposed : the sheet is still animating closed and uses it , it is dropped with this call
    String text = comment.text.trim();
    if (submitted != true) return null;
    return _run(
      () =>
          BookingsRepo.review(booking.id!, rating, text.isEmpty ? null : text),
      success: tr.reviewSubmitted,
    );
  }

  // owner <-> sitter chat in Messages , one per pair of people (not per booking)
  static Future<void> openChat(BookingItem booking) async {
    bool iAmSitter = booking.isSitterView;
    String? otherUid = iAmSitter ? booking.owner_uid : booking.sitter_uid;
    if (otherUid == null || ChatService.myUid == null) {
      toastInfo(msg: tr.chatUnavailableBooking);
      return;
    }
    String chatId = ChatService.openDirectChat(
      otherUid: otherUid,
      otherName:
          (iAmSitter ? booking.owner_name : booking.sitter_name) ??
          (iAmSitter ? tr.petOwner : tr.bkTypeSitter),
      otherAvatar: iAmSitter ? booking.owner_avatar : booking.sitter_avatar,
      onError: (_) =>
          toastInfo(msg: tr.cannotOpenChatRetry),
    );
    await navKey.currentState?.pushNamed(
      AppRoutesNames.CHAT_ROOM,
      arguments: chatId,
    );
  }

  // the phone app with the number filled in
  static Future<bool> call(String? phone) async {
    if (phone == null || phone.trim().isEmpty) {
      toastInfo(msg: tr.noPhoneNumber);
      return false;
    }
    var number = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    bool ok = await launchUrl(Uri(scheme: 'tel', path: number));
    if (!ok) toastInfo(msg: tr.cannotOpenPhone);
    return ok;
  }

  // Google Maps (app or browser) with directions to the point
  static Future<void> directions(
    double? lat,
    double? lng, {
    String? name,
  }) async {
    if (lat == null || lng == null) {
      if (name != null) await searchOnMaps(name);
      return;
    }
    var uri = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': '$lat,$lng',
    });
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      toastInfo(msg: tr.cannotOpenMapsApp);
    }
  }

  // Google Maps search , exp : the phone number of a clinic the map has no number for
  static Future<bool> searchOnMaps(
    String query, {
    double? lat,
    double? lng,
  }) async {
    var params = {'api': '1', 'query': query};
    if (lat != null && lng != null) params['query'] = '$query near $lat,$lng';
    var uri = Uri.https('www.google.com', '/maps/search/', params);
    bool ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) toastInfo(msg: tr.cannotOpenMapsApp);
    return ok;
  }

  // the clinic / hotel in the browser (Google search : phone , hours , reviews , photos)
  // the phone is never kept in the app : the API often has none , Google's is up to date
  static Future<bool> searchOnWeb(String name, {String? address}) async {
    var query = [name, address].whereType<String>().join(" ");
    var uri = Uri.https('www.google.com', '/search', {'q': query});
    bool ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) toastInfo(msg: tr.cannotOpenBrowser);
    return ok;
  }

  // call , toast the server's message , return the booking
  static Future<BookingItem?> _run(
    Future<BookingResponseEntity> Function() request, {
    required String success,
    void Function(BookingItem booking)? done,
  }) async {
    try {
      var result = await request();
      if (result.data == null) throw Exception(result.msg);
      toastInfo(msg: success);
      done?.call(result.data!);
      return result.data;
    } catch (e) {
      toastInfo(msg: errorMessage(e));
      return null;
    }
  }

  static String errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? tr.somethingWentWrong;
    }
    return tr.cannotConnect;
  }

  static Future<bool> _confirm({
    required String title,
    required String message,
    required String confirm,
  }) async {
    var context = navKey.currentContext;
    if (context == null) return false;
    var ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.primaryBackground,
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(tr.notNow),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(confirm),
          ),
        ],
      ),
    );
    return ok == true;
  }

  // dialog with a text field , returns null when cancelled , "" when left empty
  static Future<String?> _askText({
    required String title,
    required String message,
    required String hint,
    required String confirm,
    bool danger = false,
  }) async {
    var context = navKey.currentContext;
    if (context == null) return null;
    final controller = TextEditingController();
    var result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.primaryBackground,
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message),
            SizedBox(height: 12.h),
            TextField(
              controller: controller,
              maxLength: 500,
              maxLines: 3,
              minLines: 1,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(hintText: hint, counterText: ""),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(tr.back),
          ),
          TextButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(controller.text.trim()),
            child: Text(
              confirm,
              style: TextStyle(
                color: danger
                    ? AppColors.primaryElementError
                    : AppColors.primaryElement,
              ),
            ),
          ),
        ],
      ),
    );
    // not disposed for the same reason as review()
    return result;
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/page_loader.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// one booking : status timeline , pets , date , price , contact , and what can be done now
// (owner : call , directions , chat , cancel , review / sitter : accept , reject , start , complete)
// route argument : the booking id (the page below reloads when this one closes)
class BookingDetail extends StatefulWidget {
  const BookingDetail({super.key});

  @override
  State<BookingDetail> createState() => _BookingDetailState();
}

class _BookingDetailState extends State<BookingDetail> {
  int? _id;
  BookingItem? _booking;
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    PushNotifications.bookingChanges.addListener(_load);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_id != null) return;
    var args = ModalRoute.of(context)?.settings.arguments;
    _id = args is int ? args : null;
    _load();
  }

  @override
  void dispose() {
    PushNotifications.bookingChanges.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    if (_id == null) return;
    try {
      var result = await BookingsRepo.getBooking(_id!);
      if (!mounted) return;
      if (result.data == null) throw Exception(result.msg);
      setState(() {
        _booking = result.data;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = BookingActions.errorMessage(e));
    }
  }

  // run an action , then show the booking it returns (+ reload for the new timeline)
  Future<void> _act(Future<BookingItem?> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    var updated = await action();
    if (!mounted) return;
    if (updated != null) await _load();
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    var booking = _booking;
    Widget body;
    if (booking == null && _error != null) {
      body = Center(child: reminderError(_error!, _load));
    } else if (booking == null) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else {
      body = RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(top: 16.h, bottom: 40.h),
          children: [
            _header(booking),
            sectionTitle(tr.details),
            _details(booking),
            ..._contact(booking),
            ..._actions(booking),
            if (booking.review_rating != null) ...[
              sectionTitle(tr.review),
              infoCard(
                children: [
                  starRow(booking.review_rating!, size: 22),
                  if (booking.review_comment != null) ...[
                    SizedBox(height: 6.h),
                    text14Normal(text: booking.review_comment!),
                  ],
                ],
              ),
            ],
            sectionTitle(tr.status),
            infoCard(
              children: [statusTimeline(booking.timeline, type: booking.type)],
            ),
          ],
        ),
      );
    }

    return PageLoader(
      loading: _busy,
      child: Scaffold(
        backgroundColor: AppColors.primarySecondaryBackground,
        appBar: buildAppBar(
          title: tr.typeBooking(bookingTypeLabel(booking?.type)),
        ),
        body: SafeArea(child: body),
      ),
    );
  }

  Widget _header(BookingItem booking) {
    Color color = bookingStatusColor(booking.status);
    return infoCard(
      children: [
        Row(
          children: [
            booking.type == "sitter"
                ? personAvatar(
                    bookingCounterpart(booking),
                    booking.isSitterView ? null : booking.sitter_avatar,
                    size: 52,
                  )
                : roundIcon(bookingTypeIcon(booking.type), size: 52),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bookingTitle(booking),
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryText,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    booking.isSitterView
                        ? tr.bookedBy(bookingCounterpart(booking))
                        : bookingCounterpart(booking),
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.primarySecondaryElementText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Icon(bookingStatusIcon(booking.status), size: 18.sp, color: color),
            SizedBox(width: 6.w),
            Text(
              bookingStatusLabel(booking.status, type: booking.type),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
        if (booking.cancel_reason != null) ...[
          SizedBox(height: 4.h),
          text14Normal(text: tr.reasonText(booking.cancel_reason ?? "")),
        ],
      ],
    );
  }

  Widget _details(BookingItem booking) {
    bool hotel = booking.type == "hotel";
    return infoCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      children: [
        infoRow(
          Icons.schedule,
          hotel ? tr.checkInOut : tr.when,
          bookingWhen(booking),
        ),
        infoRow(
          Icons.pets,
          booking.pets.length > 1 ? tr.pets : tr.pet,
          booking.petNames,
        ),
        infoRow(
          Icons.payments_outlined,
          booking.type == "sitter" ? tr.price : tr.priceYouEntered,
          booking.price == null ? null : formatPrice(booking.price),
        ),
        infoRow(Icons.restaurant_outlined, tr.diet, booking.diet),
        infoRow(Icons.medication_outlined, tr.typeMedication, booking.medication),
        infoRow(
          Icons.notes,
          booking.type == "sitter" ? tr.specialInstructions : tr.notes,
          booking.notes,
        ),
        infoRow(
          Icons.contact_phone_outlined,
          tr.emergencyContact,
          booking.emergency_contact,
        ),
      ],
    );
  }

  List<Widget> _contact(BookingItem booking) {
    String? phone;
    String name;
    if (booking.type != "sitter") {
      // vet / hotel : no phone kept , Contact opens its Google search
      name = booking.place_name ?? "";
    } else if (booking.isSitterView) {
      phone = booking.owner_phone;
      name = booking.owner_name ?? tr.petOwner;
    } else {
      phone = booking.sitter_phone;
      name = booking.sitter_name ?? tr.bkTypeSitter;
    }
    bool hasPlace = booking.type != "sitter";

    return [
      sectionTitle(
        booking.type == "sitter"
            ? (booking.isSitterView ? tr.owner : tr.bkTypeSitter)
            : tr.place,
      ),
      infoCard(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        children: [
          infoRow(Icons.person_outline, tr.name, name),
          if (!hasPlace) infoRow(Icons.phone_outlined, tr.phone, phone),
          if (hasPlace)
            infoRow(
              Icons.location_on_outlined,
              tr.address,
              booking.place_address,
            ),
          SizedBox(height: 8.h),
          Row(
            children: [
              if (phone != null)
                Expanded(
                  child: smallButton(
                    label: tr.channelCall,
                    icon: Icons.call_outlined,
                    onTap: () => BookingActions.call(phone),
                  ),
                ),
              if (hasPlace)
                Expanded(
                  child: smallButton(
                    label: tr.contact,
                    icon: Icons.travel_explore,
                    onTap: () => BookingActions.searchOnWeb(
                      name,
                      address: booking.place_address,
                    ),
                  ),
                ),
              if ((phone != null || hasPlace) && (hasPlace || booking.has_chat))
                SizedBox(width: 10.w),
              if (hasPlace)
                Expanded(
                  child: smallButton(
                    label: tr.directions,
                    icon: Icons.directions_outlined,
                    onTap: () => BookingActions.directions(
                      booking.place_lat,
                      booking.place_lng,
                      name: booking.place_name,
                    ),
                  ),
                ),
              if (booking.has_chat)
                Expanded(
                  child: smallButton(
                    label: tr.chat,
                    icon: Icons.chat_bubble_outline,
                    onTap: () => BookingActions.openChat(booking),
                  ),
                ),
            ],
          ),
        ],
      ),
    ];
  }

  // the buttons for what can be done now
  List<Widget> _actions(BookingItem booking) {
    List<Widget> buttons = [];
    if (booking.isSitterView) {
      switch (booking.status) {
        case "pending":
          buttons = [
            smallButton(
              label: tr.reject,
              color: AppColors.primaryElementError,
              onTap: () =>
                  _act(() => BookingActions.sitterAction(booking, "reject")),
            ),
            smallButton(
              label: tr.accept,
              filled: true,
              onTap: () =>
                  _act(() => BookingActions.sitterAction(booking, "accept")),
            ),
          ];
        // in_progress : older bookings started before the Start step was removed
        case "accepted" || "in_progress":
          if (booking.canCompleteAt(DateTime.now())) {
            buttons = [
              smallButton(
                label: tr.markAsCompleted,
                icon: Icons.task_alt,
                filled: true,
                onTap: () => _act(
                  () => BookingActions.sitterAction(booking, "complete"),
                ),
              ),
            ];
          }
      }
    } else {
      if (booking.can_review) {
        buttons.add(
          smallButton(
            label: tr.rateAndReview,
            icon: Icons.star_outline_rounded,
            filled: true,
            onTap: () => _act(() => BookingActions.review(booking)),
          ),
        );
      }
      if (booking.can_cancel) {
        buttons.add(
          smallButton(
            label: tr.cancelBooking,
            color: AppColors.primaryElementError,
            onTap: () => _act(() => BookingActions.cancel(booking)),
          ),
        );
      }
    }

    String? hint;
    if (!booking.isSitterView &&
        booking.type == "sitter" &&
        booking.status == "accepted" &&
        !booking.can_cancel) {
      hint = tr.cannotCancelUnder24h;
    } else if (!booking.isSitterView && booking.status == "pending") {
      hint = tr.waitingSitterAccept;
    } else if (booking.isSitterView &&
        booking.status == "accepted" &&
        !booking.canCompleteAt(DateTime.now())) {
      hint = tr.canCompleteOnceStarts;
    }

    if (buttons.isEmpty && hint == null) return [];
    return [
      SizedBox(height: 20.h),
      if (buttons.isNotEmpty) buttonRow(buttons),
      if (hint != null)
        Padding(
          padding: EdgeInsets.fromLTRB(24.w, 10.h, 24.w, 0),
          child: Text(
            hint,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primaryThirdElementText,
            ),
          ),
        ),
    ];
  }
}

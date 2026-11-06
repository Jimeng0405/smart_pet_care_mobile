import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// chat between the owner and the sitter of one booking
// messages live in Firestore : booking_chats/{bookingId}/messages (see firestore.rules)
// the server makes the room (POST /bookings/:id/chat) and sends the push for each message
// route argument : the BookingItem
class BookingChat extends StatefulWidget {
  const BookingChat({super.key});

  @override
  State<BookingChat> createState() => _BookingChatState();
}

class _BookingChatState extends State<BookingChat> {
  BookingItem? _booking;
  String? _otherName;
  bool _ready = false;
  String? _error;
  final _text = TextEditingController();
  final String? _myUid = FirebaseAuth.instance.currentUser?.uid;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_booking != null) return;
    var args = ModalRoute.of(context)?.settings.arguments;
    _booking = args is BookingItem ? args : null;
    PushNotifications.openChatBookingId = _booking?.id;
    _open();
  }

  @override
  void dispose() {
    if (PushNotifications.openChatBookingId == _booking?.id) {
      PushNotifications.openChatBookingId = null;
    }
    _text.dispose();
    super.dispose();
  }

  CollectionReference<Map<String, dynamic>> get _messages => FirebaseFirestore
      .instance
      .collection('booking_chats')
      .doc('${_booking!.id}')
      .collection('messages');

  Future<void> _open() async {
    if (_booking == null) return;
    try {
      var name = await BookingsRepo.openChat(_booking!.id!);
      if (!mounted) return;
      setState(() {
        _otherName = name;
        _ready = true;
        _error = null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = BookingActions.errorMessage(e));
    }
  }

  Future<void> _send() async {
    var text = _text.text.trim();
    if (text.isEmpty || _myUid == null) return;
    _text.clear();
    try {
      await _messages.add({
        "sender": _myUid,
        "text": text,
        "created_at": FieldValue.serverTimestamp(),
      });
      // the push to the other side , a failure here doesn't matter
      BookingsRepo.notifyChat(_booking!.id!, text).catchError((_) {});
    } catch (e) {
      _text.text = text;
      toastInfo(msg: "Could not send the message. Please try again");
    }
  }

  @override
  Widget build(BuildContext context) {
    var booking = _booking;
    String title =
        _otherName ?? (booking == null ? "Chat" : bookingCounterpart(booking));

    Widget body;
    if (booking == null) {
      body = const SizedBox.shrink();
    } else if (_error != null) {
      body = Center(child: reminderError(_error!, _open));
    } else if (!_ready) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else {
      body = Column(
        children: [
          Expanded(child: _list()),
          _input(),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: title),
      body: SafeArea(child: body),
    );
  }

  Widget _list() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _messages
          .orderBy("created_at", descending: true)
          .limit(200)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: reminderMessageBox(
              child: Text(
                "Chat is not available. Ask the developer to enable Firestore.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.sp),
              ),
            ),
          );
        }
        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.primaryElement),
          );
        }
        var docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          return Center(
            child: Text(
              "Say hello and share any details about the booking.",
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.primaryThirdElementText,
              ),
            ),
          );
        }
        // newest at the bottom , reverse list so it starts there
        return ListView.builder(
          reverse: true,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          itemCount: docs.length,
          itemBuilder: (context, i) {
            var data = docs[i].data();
            bool mine = data["sender"] == _myUid;
            // null while my message is still being sent (the server sets the time)
            DateTime at =
                (data["created_at"] as Timestamp?)?.toDate() ?? DateTime.now();
            return _bubble(data["text"] ?? "", mine, at);
          },
        );
      },
    );
  }

  Widget _bubble(String text, bool mine, DateTime at) {
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: 270.w),
        margin: EdgeInsets.symmetric(vertical: 3.h),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: mine ? AppColors.primaryElement : AppColors.primaryBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
            bottomLeft: Radius.circular(mine ? 16.r : 4.r),
            bottomRight: Radius.circular(mine ? 4.r : 16.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: mine
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 14.sp,
                color: mine
                    ? AppColors.primaryElementText
                    : AppColors.primaryText,
              ),
            ),
            Text(
              formatDayTime(at),
              style: TextStyle(
                fontSize: 10.sp,
                color: mine
                    ? AppColors.primaryElementText.withValues(alpha: 0.7)
                    : AppColors.primaryThirdElementText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input() {
    return Container(
      color: AppColors.primaryBackground,
      padding: EdgeInsets.fromLTRB(12.w, 8.h, 6.w, 8.h),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _text,
              minLines: 1,
              maxLines: 4,
              maxLength: 2000,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: "Message",
                counterText: "",
                filled: true,
                fillColor: AppColors.primarySecondaryBackground,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14.w,
                  vertical: 10.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.send_rounded, color: AppColors.primaryElement),
            onPressed: _send,
          ),
        ],
      ),
    );
  }
}

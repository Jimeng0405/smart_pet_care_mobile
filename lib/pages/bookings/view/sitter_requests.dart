import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// sitter mode : bookings made with me
// Requests (pending , accept / reject right here) | Upcoming (accepted , in progress) | Past
class SitterRequests extends StatefulWidget {
  const SitterRequests({super.key});

  @override
  State<SitterRequests> createState() => _SitterRequestsState();
}

List<(String, IconData)> get _tabs => [
  (tr.requests, Icons.inbox_outlined),
  (tr.bkTabUpcoming, Icons.event_outlined),
  (tr.past, Icons.history),
];

class _SitterRequestsState extends State<SitterRequests> {
  List<BookingItem> _bookings = [];
  bool _loading = true;
  String? _error;
  int _tab = 0;
  // booking ids with an action running
  final Set<int> _busy = {};

  @override
  void initState() {
    super.initState();
    PushNotifications.bookingChanges.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    PushNotifications.bookingChanges.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    try {
      var result = await BookingsRepo.getSitterRequests();
      if (!mounted) return;
      if (result.data == null) throw Exception(result.msg);
      setState(() {
        _bookings = result.data!;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = BookingActions.errorMessage(e);
      });
    }
  }

  List<BookingItem> _inTab(int tab) {
    bool Function(BookingItem) test = switch (tab) {
      0 => (b) => b.status == "pending",
      1 => (b) => b.status == "accepted" || b.status == "in_progress",
      _ => (b) => ["completed", "rejected", "cancelled"].contains(b.status),
    };
    var list = _bookings.where(test).toList();
    // past : newest first
    if (tab == 2) list = list.reversed.toList();
    return list;
  }

  Future<void> _act(BookingItem booking, String action) async {
    setState(() => _busy.add(booking.id!));
    var updated = await BookingActions.sitterAction(booking, action);
    if (!mounted) return;
    setState(() => _busy.remove(booking.id));
    if (updated != null) _load();
  }

  @override
  Widget build(BuildContext context) {
    var list = _inTab(_tab);
    Widget content;
    if (_loading) {
      content = reminderLoader();
    } else if (_error != null) {
      content = reminderError(_error!, _load);
    } else if (list.isEmpty) {
      content = emptyState(
        _tabs[_tab].$2,
        _tab == 0
            ? tr.noNewRequests
            : _tab == 1
            ? tr.nothingComingUp
            : tr.noPastBookings,
        _tab == 0
            ? tr.ownerRequestsShowHere
            : tr.acceptedShowHere,
      );
    } else {
      content = cardList([
        for (var booking in list)
          bookingCard(
            booking: booking,
            onTap: () async {
              await BookingActions.openDetail(booking.id!);
              if (mounted) _load();
            },
            // accept / reject inside the request's own card
            footer: booking.status == "pending"
                ? Row(
                    children: [
                      Expanded(
                        child: smallButton(
                          label: tr.reject,
                          color: AppColors.primaryElementError,
                          onTap: _busy.contains(booking.id)
                              ? null
                              : () => _act(booking, "reject"),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: smallButton(
                          label: tr.accept,
                          filled: true,
                          onTap: _busy.contains(booking.id)
                              ? null
                              : () => _act(booking, "accept"),
                        ),
                      ),
                    ],
                  )
                : null,
          ),
      ]);
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(
        title: tr.sitterModeTitle,
      ),
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryElement,
          onRefresh: _load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: 12.h, bottom: 32.h),
            children: [
              segmentedToggle(
                options: [
                  for (int i = 0; i < _tabs.length; i++)
                    (
                      i == 0 && _inTab(0).isNotEmpty
                          ? tr.tabWithCount(_tabs[i].$1, _inTab(0).length)
                          : _tabs[i].$1,
                      _tabs[i].$2,
                    ),
                ],
                selected: _tab,
                onChange: (i) => setState(() => _tab = i),
              ),
              SizedBox(height: 16.h),
              content,
            ],
          ),
        ),
      ),
    );
  }
}

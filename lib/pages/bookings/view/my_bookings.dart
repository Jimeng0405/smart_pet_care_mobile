import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/provider/bookings_notifier.dart';
import 'package:smart_pet_care/pages/bookings/provider/bookings_state.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// the Bookings tab : entry to vets / sitters / hotels , and every booking by status
class MyBookings extends ConsumerStatefulWidget {
  const MyBookings({super.key});

  @override
  ConsumerState<MyBookings> createState() => _MyBookingsState();
}

class _MyBookingsState extends ConsumerState<MyBookings> {
  @override
  void initState() {
    super.initState();
    // a push said a booking changed
    PushNotifications.bookingChanges.addListener(_reload);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reload());
  }

  @override
  void dispose() {
    PushNotifications.bookingChanges.removeListener(_reload);
    super.dispose();
  }

  Future<void> _reload() => ref.read(bookingsProvider.notifier).load();

  // any page that may have changed a booking : reload when back
  Future<void> _open(String route, {Object? arguments}) async {
    await navKey.currentState?.pushNamed(route, arguments: arguments);
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bookingsProvider);
    final notifier = ref.read(bookingsProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: tr.myBookings, bold: true),
      body: RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: _reload,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          // the floating nav bar is drawn over the page
          padding: EdgeInsets.only(
            top: 16.h,
            bottom: MediaQuery.of(context).padding.bottom + 24.h,
          ),
          children: [
            bookingEntryCards(
              onVets: () => _open(AppRoutesNames.PLACES, arguments: "vet"),
              onSitters: () => _open(AppRoutesNames.SITTERS),
              onHotels: () => _open(AppRoutesNames.PLACES, arguments: "hotel"),
            ),
            if (state.isSitter) ...[
              SizedBox(height: 14.h),
              sitterModeBanner(
                pending: state.pendingRequests,
                onTap: () => _open(AppRoutesNames.SITTER_REQUESTS),
              ),
            ],
            sectionTitle(tr.bookings),
            statusTabs(
              tabs: bookingTabs,
              selected: state.tab,
              count: state.count,
              onSelect: notifier.selectTab,
            ),
            SizedBox(height: 12.h),
            typeFilterBar(selected: state.type, onSelect: notifier.selectType),
            SizedBox(height: 12.h),
            _list(state),
          ],
        ),
      ),
    );
  }

  Widget _list(BookingsState state) {
    if (state.isLoading) return reminderLoader();
    if (state.errorMsg != null && state.bookings.isEmpty) {
      return reminderError(state.errorMsg!, _reload);
    }
    var bookings = state.visible;
    if (bookings.isEmpty) {
      return emptyState(
        Icons.event_available_outlined,
        tr.noBookingsInTab(
          bookingTabs.firstWhere((t) => t.$1 == state.tab).$2.toLowerCase(),
        ),
        state.tab == "upcoming"
            ? tr.noUpcomingBookingsHint
            : tr.theyWillShowHere,
      );
    }
    return cardList([
      for (var booking in bookings)
        bookingCard(
          booking: booking,
          onTap: () async {
            await BookingActions.openDetail(booking.id!);
            if (mounted) _reload();
          },
        ),
    ]);
  }
}

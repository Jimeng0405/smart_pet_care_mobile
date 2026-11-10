import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/deep_links.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_textfields.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/page_loader.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/provider/bookings_notifier.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/community/view/location_picker.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart'
    show confirmDialog;
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';
import 'package:url_launcher/url_launcher.dart';

const String _planPrice = "RM19.90 / month";

// what one unit of each service is
const Map<String, String> _serviceUnits = {
  "home_visit": "visit",
  "feeding": "visit",
  "walking": "hour",
  "overnight": "night",
  "sitter_place": "night",
};

// Become a sitter : fill in the profile , pay the monthly subscription on Stripe's page ,
// then the sitter is listed. Afterwards the same page edits the profile and cancels.
class SitterApplication extends ConsumerStatefulWidget {
  const SitterApplication({super.key});

  @override
  ConsumerState<SitterApplication> createState() => _SitterApplicationState();
}

class _SitterApplicationState extends ConsumerState<SitterApplication>
    with WidgetsBindingObserver {
  final _bio = TextEditingController();
  final _experience = TextEditingController();
  final _area = TextEditingController();
  final Map<String, TextEditingController> _prices = {
    for (var s in sitterServices) s.$1: TextEditingController(),
  };
  final Set<String> _animals = {};
  final Set<String> _services = {};
  LatLng? _point;

  SitterItem? _profile;
  bool _loading = true;
  String? _error;
  bool _busy = false;
  bool _showErrors = false;
  // left for the Stripe page , check the result when the app is back
  bool _awaitingPayment = false;
  StreamSubscription<void>? _paymentReturns;

  bool get _active => _profile?.active ?? false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _paymentReturns = DeepLinks.sitterPaymentReturns.listen(
      (_) => _onPaymentReturn(),
    );
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _paymentReturns?.cancel();
    for (var c in [_bio, _experience, _area, ..._prices.values]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _awaitingPayment && !_busy) {
      _checkPayment();
    }
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      SitterItem? profile;
      try {
        // the latest from Stripe , a payment may have finished while the app was closed
        profile = await BookingsRepo.syncSitterSubscription();
      } catch (e) {
        profile = await BookingsRepo.getMySitterProfile();
      }
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _loading = false;
        if (profile != null) _fillForm(profile);
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = BookingActions.errorMessage(e);
      });
    }
  }

  void _fillForm(SitterItem profile) {
    _bio.text = profile.bio ?? "";
    _experience.text = "${profile.experience_years}";
    _area.text = profile.service_area ?? "";
    _animals.addAll(profile.animal_types);
    if (profile.lat != null && profile.lng != null) {
      _point = LatLng(profile.lat!, profile.lng!);
    }
    for (var s in profile.services) {
      _services.add(s.service);
      _prices[s.service]?.text = s.price == s.price.roundToDouble()
          ? s.price.toStringAsFixed(0)
          : s.price.toStringAsFixed(2);
    }
  }

  // ---- validation : shown in red after the button was pressed ----

  String? get _bioError =>
      _bio.text.trim().isEmpty ? "Tell owners a little about yourself" : null;

  String? get _experienceError {
    int? years = int.tryParse(_experience.text.trim());
    if (years == null || years < 0) return "Enter your years of experience";
    return years > 60 ? "Must be 60 years or less" : null;
  }

  String? get _areaError =>
      _area.text.trim().isEmpty ? "Enter the area you cover" : null;

  String? get _animalsError =>
      _animals.isEmpty ? "Choose at least one animal" : null;

  String? get _pointError =>
      _point == null ? "Pin your location on the map" : null;

  String? get _servicesError =>
      _services.isEmpty ? "Choose at least one service" : null;

  String? _priceError(String service) {
    double? price = double.tryParse(_prices[service]!.text.trim());
    if (price == null || price < 0) return "Enter a price";
    return price > 100000 ? "Price is too high" : null;
  }

  bool get _formValid =>
      _bioError == null &&
      _experienceError == null &&
      _areaError == null &&
      _animalsError == null &&
      _pointError == null &&
      _servicesError == null &&
      _services.every((s) => _priceError(s) == null);

  Map<String, dynamic> _body() => {
    "bio": _bio.text.trim(),
    "experience_years": int.parse(_experience.text.trim()),
    "animal_types": _animals.toList(),
    "service_area": _area.text.trim(),
    "lat": _point!.latitude,
    "lng": _point!.longitude,
    "services": [
      for (var s in _services)
        {
          "service": s,
          "price": double.parse(_prices[s]!.text.trim()),
          "unit": _serviceUnits[s],
        },
    ],
  };

  // ---- actions ----

  // the Bookings tab shows the sitter banner from this
  void _refreshBookings() => ref.read(bookingsProvider.notifier).load();

  Future<void> _pickPoint() async {
    var point = await pickLocation(
      context,
      LocationPickerArgs(
        initial: _point,
        title: "Where are you based?",
        hint: "Owners nearby see you first",
        confirmText: "Set location",
        pinColor: AppColors.primaryElement,
      ),
    );
    if (point != null && mounted) setState(() => _point = point);
  }

  // save the profile , then pay (a sitter who is already active only saves)
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() => _showErrors = true);
    if (!_formValid) {
      toastInfo(msg: tr.fillMissingDetails);
      return;
    }

    setState(() => _busy = true);
    try {
      var saved = await BookingsRepo.saveMySitterProfile(_body());
      if (!mounted) return;
      setState(() => _profile = saved);
      if (saved.active) {
        toastInfo(msg: "Profile saved");
        return;
      }
      String url = await BookingsRepo.startSitterCheckout();
      // iOS : stay inside the app , leaving to Safari adds "< Safari" on return
      bool opened = await launchUrl(
        Uri.parse(url),
        mode: Platform.isIOS
            ? LaunchMode.inAppBrowserView
            : LaunchMode.externalApplication,
      );
      if (opened) {
        _awaitingPayment = true;
      } else {
        toastInfo(msg: "Couldn't open the payment page");
      }
    } catch (e) {
      toastInfo(msg: BookingActions.errorMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // the Stripe page finished , the iOS in-app browser doesn't close by itself
  Future<void> _onPaymentReturn() async {
    if (!_awaitingPayment) return;
    if (Platform.isIOS) await closeInAppWebView();
    if (mounted && !_busy) _checkPayment();
  }

  // back from Stripe's page
  Future<void> _checkPayment() async {
    setState(() => _busy = true);
    try {
      var profile = await BookingsRepo.syncSitterSubscription();
      if (!mounted) return;
      setState(() => _profile = profile);
      if (profile?.active ?? false) {
        _awaitingPayment = false;
        toastInfo(msg: "You're now a pet sitter!");
        _refreshBookings();
      }
    } catch (e) {
      toastInfo(msg: BookingActions.errorMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _cancel() async {
    var end = _profile?.subscription?.periodEnd;
    bool ok = await confirmDialog(
      context,
      title: "Cancel subscription?",
      message: end == null
          ? "You will stay listed until the end of the period you paid for."
          : "You will stay listed until ${formatFullDate(end)}. After that owners can't find or book you, but you can finish accepted bookings.",
      confirmText: "Cancel subscription",
    );
    if (ok) {
      await _changeRenewal(
        BookingsRepo.cancelSitterSubscription,
        "Subscription cancelled",
      );
    }
  }

  Future<void> _changeRenewal(
    Future<SitterItem?> Function() action,
    String done,
  ) async {
    setState(() => _busy = true);
    try {
      var profile = await action();
      if (!mounted) return;
      setState(() => _profile = profile);
      toastInfo(msg: done);
    } catch (e) {
      toastInfo(msg: BookingActions.errorMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // ---- page ----

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_loading) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else if (_error != null) {
      body = Center(child: reminderError(_error!, _load));
    } else {
      body = ListView(
        padding: EdgeInsets.only(top: 16.h, bottom: 32.h),
        children: [
          _statusCard(),
          ..._form(),
          SizedBox(height: 32.h),
          Center(
            child: appButton(
              buttonName: _active
                  ? tr.saveChanges
                  : "Continue to payment · $_planPrice",
              func: _busy ? null : _submit,
            ),
          ),
          ..._renewalAction(),
        ],
      );
    }

    return PageLoader(
      loading: _busy,
      child: Scaffold(
        backgroundColor: AppColors.primarySecondaryBackground,
        appBar: buildAppBar(
          title: _active ? "Sitter subscription" : tr.becomeSitter,
        ),
        body: SafeArea(child: body),
      ),
    );
  }

  Widget _statusCard() {
    var subscription = _profile?.subscription;
    String title;
    String message;
    Color color = AppColors.primaryElement;
    String? end = subscription?.periodEnd == null
        ? null
        : formatFullDate(subscription!.periodEnd!);

    if (_active && subscription!.cancelAtPeriodEnd) {
      title = "Cancelled";
      message =
          "You stay listed until $end. After that owners can't find or book you.";
      color = AppColors.primaryElementError;
    } else if (_active) {
      title = "Active · $_planPrice";
      message = "Owners can find and book you. Renews on $end.";
    } else if (subscription?.paymentFailed ?? false) {
      title = "Payment failed";
      message = "You are hidden from owners. Pay again to get new bookings. You can still finish accepted bookings.";
      color = AppColors.primaryElementError;
    } else if (subscription != null) {
      title = "Subscription ended";
      message = "You are hidden from owners. Subscribe again to get new bookings. You can still finish accepted bookings.";
      color = AppColors.primaryElementError;
    } else {
      title = _planPrice;
      message = "Fill in your profile, then pay to start getting bookings straight away. Cancel anytime.";
    }

    return infoCard(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
        SizedBox(height: 4.h),
        text14Normal(text: message),
      ],
    );
  }

  Widget _redText(String? error) => error == null || !_showErrors
      ? const SizedBox.shrink()
      : Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: fieldErrorText(error),
        );

  List<Widget> _form() {
    return [
      formLabel("About you"),
      formTextField(
        controller: _bio,
        hintText: "Your experience with pets, your home, how you care for them",
        maxLines: 4,
        maxLength: 1000,
        onChanged: (_) => setState(() {}),
        errorText: _showErrors ? _bioError : null,
      ),
      formLabel("Years of experience"),
      formTextField(
        controller: _experience,
        icon: Icons.workspace_premium_outlined,
        hintText: "e.g. 3",
        maxLength: 2,
        keyboardType: TextInputType.number,
        onChanged: (_) => setState(() {}),
        errorText: _showErrors ? _experienceError : null,
      ),
      formLabel("Animals you look after"),
      chipWrap([
        for (var a in animalTypes)
          selectChip(
            label: a.$2,
            selected: _animals.contains(a.$1),
            onTap: () => setState(() {
              if (!_animals.remove(a.$1)) _animals.add(a.$1);
            }),
          ),
      ]),
      _redText(_animalsError),
      formLabel("Area you cover"),
      formTextField(
        controller: _area,
        icon: Icons.map_outlined,
        hintText: "e.g. Petaling Jaya, Subang",
        maxLength: 150,
        onChanged: (_) => setState(() {}),
        errorText: _showErrors ? _areaError : null,
      ),
      SizedBox(height: 10.h),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: pickerField(
          icon: Icons.add_location_alt_outlined,
          text: _point == null ? "Pin your location" : "Location pinned",
          onTap: _pickPoint,
        ),
      ),
      _redText(_pointError),
      formLabel("Services you offer"),
      chipWrap([
        for (var s in sitterServices)
          selectChip(
            label: s.$2,
            icon: s.$3,
            selected: _services.contains(s.$1),
            onTap: () => setState(() {
              if (!_services.remove(s.$1)) _services.add(s.$1);
            }),
          ),
      ]),
      _redText(_servicesError),
      for (var s in sitterServices)
        if (_services.contains(s.$1)) ...[
          formLabel("${s.$2} price (RM per ${_serviceUnits[s.$1]})"),
          formTextField(
            controller: _prices[s.$1]!,
            icon: Icons.payments_outlined,
            hintText: "e.g. 30",
            maxLength: 9,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
            errorText: _showErrors ? _priceError(s.$1) : null,
          ),
        ],
    ];
  }

  // cancel , or undo a cancel while the paid period is still running
  List<Widget> _renewalAction() {
    if (!_active) return [];
    bool cancelled = _profile!.subscription?.cancelAtPeriodEnd ?? false;
    return [
      SizedBox(height: 12.h),
      Center(
        child: TextButton(
          onPressed: _busy
              ? null
              : cancelled
              ? () => _changeRenewal(
                  BookingsRepo.resumeSitterSubscription,
                  "Your subscription will keep renewing",
                )
              : _cancel,
          child: Text(
            cancelled ? "Keep my subscription" : "Cancel subscription",
            style: TextStyle(
              fontSize: 15.sp,
              color: cancelled
                  ? AppColors.primaryElement
                  : AppColors.primaryElementError,
            ),
          ),
        ),
      ),
    ];
  }
}

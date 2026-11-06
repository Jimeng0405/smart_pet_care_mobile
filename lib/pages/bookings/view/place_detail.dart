import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// a clinic / hotel : address , hours , services , phone , directions
// not booked in the app : Call -> back in the app , "Did you book?" -> save it
// route argument : PlaceArgs
class PlaceDetail extends StatefulWidget {
  const PlaceDetail({super.key});

  @override
  State<PlaceDetail> createState() => _PlaceDetailState();
}

class _PlaceDetailState extends State<PlaceDetail> with WidgetsBindingObserver {
  late PlaceArgs _args;
  bool _started = false;
  // the phone app / Google Maps was opened , ask when the user comes back
  bool _askOnReturn = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    var args = ModalRoute.of(context)?.settings.arguments;
    _args = args is PlaceArgs ? args : const PlaceArgs(type: "vet");
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _askOnReturn) {
      _askOnReturn = false;
      // let the page settle after coming back
      Future.delayed(const Duration(milliseconds: 400), _askIfBooked);
    }
  }

  bool get _isVet => _args.type == "vet";

  Future<void> _call(String phone) async {
    _askOnReturn = await BookingActions.call(phone);
  }

  Future<void> _findNumber(PlaceItem place) async {
    _askOnReturn = await BookingActions.searchOnMaps(
      place.name,
      lat: place.lat,
      lng: place.lng,
    );
  }

  Future<void> _askIfBooked() async {
    if (!mounted) return;
    var booked = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.primaryBackground,
        title: Text(
          _isVet ? "Did you book an appointment?" : "Did you book a stay?",
        ),
        content: Text(
          "Save the date and time here. We'll remind you and keep it in My Bookings.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text("Yes, save it"),
          ),
        ],
      ),
    );
    if (booked == true) _save();
  }

  void _save() {
    navKey.currentState?.pushNamed(AppRoutesNames.SAVE_VISIT, arguments: _args);
  }

  @override
  Widget build(BuildContext context) {
    var place = _args.place;
    if (place == null) {
      return Scaffold(
        appBar: buildAppBar(title: "Place"),
        body: const SizedBox.shrink(),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: _isVet ? "Vet clinic" : "Pet hotel"),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.only(top: 16.h, bottom: 40.h),
          children: [
            infoCard(
              children: [
                Row(
                  children: [
                    roundIcon(
                      bookingTypeIcon(_args.type),
                      size: 52,
                      color: _isVet
                          ? AppColors.primaryElementError
                          : AppColors.primaryElementStatus,
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            place.name,
                            style: TextStyle(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryText,
                            ),
                          ),
                          if (place.distanceKm != null)
                            text14Normal(
                              text: "${formatDistance(place.distanceKm)} away",
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Wrap(
                  spacing: 6.w,
                  runSpacing: 4.h,
                  children: [
                    openBadge(place.openNow),
                    for (var s in place.services)
                      statusBadge(
                        vetServiceLabel(s),
                        AppColors.primarySecondaryElementText,
                      ),
                  ],
                ),
              ],
            ),
            sectionTitle("Info"),
            infoCard(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              children: [
                infoRow(
                  Icons.location_on_outlined,
                  "Address",
                  place.address ?? "Not on the map",
                ),
                infoRow(
                  Icons.access_time,
                  "Hours",
                  place.openingHours == null
                      ? "Not on the map"
                      : place.openingHours!
                            .split(';')
                            .map((s) => s.trim())
                            .join("\n"),
                ),
                infoRow(
                  Icons.phone_outlined,
                  "Phone",
                  place.phone ?? "Not on the map",
                ),
                infoRow(Icons.language, "Website", place.website),
              ],
            ),
            SizedBox(height: 20.h),
            buttonRow([
              place.phone != null
                  ? smallButton(
                      label: "Call",
                      icon: Icons.call_outlined,
                      filled: true,
                      onTap: () => _call(place.phone!),
                    )
                  : smallButton(
                      label: "Find number",
                      icon: Icons.travel_explore,
                      filled: true,
                      onTap: () => _findNumber(place),
                    ),
              smallButton(
                label: "Directions",
                icon: Icons.directions_outlined,
                onTap: () => BookingActions.directions(place.lat, place.lng),
              ),
            ]),
            SizedBox(height: 12.h),
            Center(
              child: textUnderline(
                text: _isVet
                    ? "I already booked an appointment"
                    : "I already booked a stay",
                func: _save,
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 0),
              child: Text(
                _isVet
                    ? "Clinics aren't booked in the app. Call them, then save the appointment here for a reminder."
                    : "Hotels aren't booked in the app. Call them to check rooms and price, then save the stay here.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.primaryThirdElementText,
                ),
              ),
            ),
            if (place.phone == null)
              Padding(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 0),
                child: Text(
                  "The free map has no phone number for this place. Find number opens Google Maps.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primaryThirdElementText,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

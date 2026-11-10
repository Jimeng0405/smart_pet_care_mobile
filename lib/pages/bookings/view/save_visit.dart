import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/page_loader.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// "Did you book?" -> save the vet appointment / hotel stay that was booked by phone
// route argument : PlaceArgs (place null = typed in by hand)
class SaveVisit extends StatefulWidget {
  const SaveVisit({super.key});

  @override
  State<SaveVisit> createState() => _SaveVisitState();
}

// vet : what the visit is for
// (value , label) , the label is saved as the booking title
List<(String, String)> get _vetPurposes => [
  ("checkup", tr.purposeCheckup),
  ("vaccination", tr.typeVaccination),
  ("surgery", tr.purposeSurgery),
  ("dental", tr.purposeDental),
  ("grooming", tr.typeGrooming),
  ("other", tr.speciesOther),
];

class _SaveVisitState extends State<SaveVisit> {
  late PlaceArgs _args;
  bool _started = false;
  final _name = TextEditingController();
  final _address = TextEditingController();
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _notes = TextEditingController();
  final _diet = TextEditingController();
  final _medication = TextEditingController();

  List<PetItem> _pets = [];
  bool _loadingPets = true;
  Set<int> _petIds = {};
  String _purpose = "checkup";
  late DateTime _start;
  late DateTime _end;
  bool _reminder = true;
  bool _saving = false;
  // Save was tapped -> the empty required field shows its red message
  bool _showErrors = false;

  bool get _isVet => _args.type == "vet";

  String? get _nameError => _name.text.trim().isNotEmpty
      ? null
      : _isVet
      ? tr.enterClinicName
      : tr.enterHotelName;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    var args = ModalRoute.of(context)?.settings.arguments;
    _args = args is PlaceArgs ? args : const PlaceArgs(type: "vet");
    var place = _args.place;
    _name.text = place?.name ?? "";
    _address.text = place?.address ?? "";

    // tomorrow 10 AM , hotel : 2 nights
    DateTime now = DateTime.now();
    _start = DateTime(now.year, now.month, now.day + 1, 10);
    _end = DateTime(now.year, now.month, now.day + 3, 10);
    _loadPets();
  }

  @override
  void dispose() {
    for (var c in [
      _name,
      _address,
      _title,
      _price,
      _notes,
      _diet,
      _medication,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _loadPets() async {
    try {
      var result = await BookingsRepo.getPets();
      if (!mounted) return;
      var pets = result.data ?? [];
      setState(() {
        _pets = pets;
        _loadingPets = false;
        if (pets.length == 1) _petIds = {pets.first.id!};
      });
    } catch (e) {
      if (mounted) setState(() => _loadingPets = false);
    }
  }

  String? _validate() {
    if (_nameError != null) return tr.fillMissingDetails;
    if (_petIds.isEmpty) return tr.chooseOnePet;
    if (_start.isBefore(DateTime.now())) return tr.pickFutureTime;
    if (!_isVet && !_end.isAfter(_start)) {
      return tr.checkoutAfterCheckin;
    }
    if (_price.text.trim().isNotEmpty &&
        double.tryParse(_price.text.trim()) == null) {
      return tr.enterValidPrice;
    }
    return null;
  }

  Future<void> _save() async {
    setState(() => _showErrors = true);
    String? problem = _validate();
    if (problem != null) {
      toastInfo(msg: problem);
      return;
    }
    String? optional(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    var place = _args.place;

    String? title;
    if (_isVet) {
      title = _purpose == "other"
          ? optional(_title) ?? tr.typeAppointment
          : _vetPurposes.firstWhere((p) => p.$1 == _purpose).$2;
    }

    setState(() => _saving = true);
    try {
      var result = await BookingsRepo.createBooking({
        "type": _args.type,
        "pet_ids": _petIds.toList(),
        "title": title,
        "start_at": _start.toUtc().toIso8601String(),
        if (!_isVet) "end_at": _end.toUtc().toIso8601String(),
        "place_name": _name.text.trim(),
        "place_address": optional(_address),
        "place_lat": place?.lat,
        "place_lng": place?.lng,
        "place_ref": place?.ref,
        "price": optional(_price) == null
            ? null
            : double.parse(_price.text.trim()),
        "notes": optional(_notes),
        if (!_isVet) "diet": optional(_diet),
        if (!_isVet) "medication": optional(_medication),
        "create_reminder": _reminder,
      });
      if (result.data == null) throw Exception(result.msg);
      // the new appointment reminder on the phone
      ReminderNotifications.sync();
      toastInfo(msg: tr.bookingSaved);
      // back to My Bookings and show it
      navKey.currentState?.popUntil((route) => route.isFirst);
      navKey.currentState?.pushNamed(
        AppRoutesNames.BOOKING_DETAIL,
        arguments: result.data!.id,
      );
    } catch (e) {
      toastInfo(msg: BookingActions.errorMessage(e));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool manual = _args.place == null;
    return PageLoader(
      loading: _saving,
      child: Scaffold(
        backgroundColor: AppColors.primarySecondaryBackground,
        appBar: buildAppBar(
          title: _isVet ? tr.saveAppointment : tr.saveHotelStay,
        ),
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.only(bottom: 40.h),
            children: [
              formLabel(_isVet ? tr.clinic : tr.bkTypeHotel),
              formTextField(
                controller: _name,
                icon: bookingTypeIcon(_args.type),
                hintText: _isVet ? tr.clinicName : tr.hotelName,
                maxLength: 200,
                onChanged: (_) => setState(() {}),
                errorText: _showErrors ? _nameError : null,
              ),
              if (manual || _address.text.isEmpty) ...[
                SizedBox(height: 10.h),
                formTextField(
                  controller: _address,
                  icon: Icons.location_on_outlined,
                  hintText: tr.addressOptional,
                  maxLength: 500,
                  onChanged: (_) {},
                ),
              ],
              if (_isVet) ...[
                formLabel(tr.whatIsItFor),
                chipWrap([
                  for (var (value, label) in _vetPurposes)
                    selectChip(
                      label: label,
                      selected: _purpose == value,
                      onTap: () => setState(() => _purpose = value),
                    ),
                ]),
                if (_purpose == "other") ...[
                  SizedBox(height: 10.h),
                  formTextField(
                    controller: _title,
                    hintText: tr.purposeOtherHint,
                    maxLength: 150,
                    onChanged: (_) {},
                  ),
                ],
              ],
              formLabel(tr.forWhichPets),
              _petChips(),
              ..._timeSection(),
              formLabel(
                _isVet ? tr.priceOptional : tr.priceQuotedOptional,
              ),
              formTextField(
                controller: _price,
                icon: Icons.payments_outlined,
                hintText: tr.priceHint,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                maxLength: 10,
                onChanged: (_) {},
              ),
              if (!_isVet) ...[
                formLabel(tr.diet),
                formTextField(
                  controller: _diet,
                  icon: Icons.restaurant_outlined,
                  hintText: tr.dietHint,
                  maxLines: 2,
                  maxLength: 500,
                  onChanged: (_) {},
                ),
                formLabel(tr.typeMedication),
                formTextField(
                  controller: _medication,
                  icon: Icons.medication_outlined,
                  hintText: tr.medicationHint,
                  maxLines: 2,
                  maxLength: 500,
                  onChanged: (_) {},
                ),
              ],
              formLabel(
                _isVet ? tr.notesOptional : tr.careInstructionsOptional,
              ),
              formTextField(
                controller: _notes,
                hintText: _isVet
                    ? tr.notesHint
                    : tr.hotelNotesHint,
                maxLines: 3,
                maxLength: 1000,
                onChanged: (_) {},
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: SwitchListTile(
                  value: _reminder,
                  activeThumbColor: AppColors.primaryElement,
                  onChanged: (value) => setState(() => _reminder = value),
                  title: Text(
                    _isVet
                        ? tr.remindAppointment
                        : tr.remindCheckin,
                    style: TextStyle(fontSize: 14.sp),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Center(
                child: appButton(
                  buttonName: tr.saveBooking,
                  func: _saving ? null : _save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _petChips() {
    if (_loadingPets) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: LinearProgressIndicator(color: AppColors.primaryElement),
      );
    }
    if (_pets.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: text14Normal(text: tr.addPetFirstShort),
      );
    }
    return chipWrap([
      for (var pet in _pets)
        selectChip(
          label: pet.name ?? "",
          icon: _petIds.contains(pet.id) ? Icons.check : Icons.pets,
          selected: _petIds.contains(pet.id),
          onTap: () => setState(() {
            if (!_petIds.remove(pet.id)) _petIds.add(pet.id!);
          }),
        ),
    ]);
  }

  List<Widget> _timeSection() {
    Widget row(String label, DateTime value, void Function(DateTime) onChange) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: pickerField(
                icon: Icons.calendar_today_outlined,
                text: formatFullDate(value),
                onTap: () async {
                  DateTime today = dateOnly(DateTime.now());
                  var date = await showDateCalendar(
                    context,
                    initial: value.isBefore(today) ? today : value,
                    firstDate: today,
                    lastDate: DateTime(today.year + 1, today.month, today.day),
                  );
                  if (date != null) {
                    onChange(
                      DateTime(
                        date.year,
                        date.month,
                        date.day,
                        value.hour,
                        value.minute,
                      ),
                    );
                  }
                },
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 2,
              child: pickerField(
                icon: Icons.access_time,
                text: formatTime(value),
                onTap: () async {
                  var time = await showTimeWheel(
                    context,
                    initial: value,
                    title: label,
                  );
                  if (time != null) {
                    onChange(
                      DateTime(
                        value.year,
                        value.month,
                        value.day,
                        time.hour,
                        time.minute,
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      );
    }

    if (_isVet) {
      return [
        formLabel(tr.appointment),
        row(tr.appointment, _start, (v) => setState(() => _start = v)),
      ];
    }
    int nights = _end.difference(_start).inHours <= 0
        ? 0
        : (_end.difference(_start).inHours / 24).ceil();
    return [
      formLabel(tr.checkIn),
      row(
        tr.checkIn,
        _start,
        (v) => setState(() {
          _start = v;
          // keep the stay length when check-in moves past check-out
          if (!_end.isAfter(_start)) _end = _start.add(const Duration(days: 1));
        }),
      ),
      formLabel(tr.checkOut),
      row(tr.checkOut, _end, (v) => setState(() => _end = v)),
      Padding(
        padding: EdgeInsets.fromLTRB(20.w, 6.h, 20.w, 0),
        child: text14Normal(
          text: nights == 0
              ? tr.checkoutAfterCheckin
              : tr.nightsCount(nights),
        ),
      ),
    ];
  }
}

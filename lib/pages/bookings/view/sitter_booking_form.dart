import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// book a sitter : service , start / end , pets , special instructions , emergency contact
// sent as pending , the sitter accepts or rejects
// route argument : the SitterItem from the profile (services + unavailable days)
class SitterBookingForm extends StatefulWidget {
  const SitterBookingForm({super.key});

  @override
  State<SitterBookingForm> createState() => _SitterBookingFormState();
}

// units of a service between start and end , same rules as the server :
// hour = started hours , night = started 24h blocks , visit = one per day
int serviceUnits(String unit, DateTime start, DateTime end) {
  var length = end.difference(start);
  if (length.inMinutes <= 0) return 0;
  switch (unit) {
    case "hour":
      return (length.inMinutes / 60).ceil();
    case "night":
      return (length.inMinutes / (24 * 60)).ceil();
    default:
      return dateOnly(end).difference(dateOnly(start)).inDays + 1;
  }
}

class _SitterBookingFormState extends State<SitterBookingForm> {
  SitterItem? _sitter;
  final _notes = TextEditingController();
  final _emergency = TextEditingController();

  List<PetItem> _pets = [];
  bool _loadingPets = true;
  Set<int> _petIds = {};
  String? _service;
  late DateTime _start;
  late DateTime _end;
  bool _saving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sitter != null) return;
    var args = ModalRoute.of(context)?.settings.arguments;
    _sitter = args is SitterItem ? args : null;
    DateTime now = DateTime.now();
    DateTime day = _firstFreeDay(DateTime(now.year, now.month, now.day + 1));
    _start = DateTime(day.year, day.month, day.day, 9);
    _service = _sitter?.services.isNotEmpty == true
        ? _sitter!.services.first.service
        : null;
    _end = _defaultEnd(_start);
    _loadPets();
  }

  @override
  void dispose() {
    _notes.dispose();
    _emergency.dispose();
    super.dispose();
  }

  SitterService? get _selected =>
      _service == null ? null : _sitter?.serviceOf(_service!);

  bool _isFree(DateTime day) =>
      !(_sitter?.unavailable_dates.contains(formatApiDate(day)) ?? false);

  DateTime _firstFreeDay(DateTime from) {
    DateTime day = dateOnly(from);
    for (int i = 0; i < 120 && !_isFree(day); i++) {
      day = DateTime(day.year, day.month, day.day + 1);
    }
    return day;
  }

  // walking : 1 hour , overnight / sitter's place : the next morning , visits : 1 hour the same day
  DateTime _defaultEnd(DateTime start) {
    switch (_selected?.unit) {
      case "night":
        return DateTime(
          start.year,
          start.month,
          start.day + 1,
          start.hour,
          start.minute,
        );
      default:
        return start.add(const Duration(hours: 1));
    }
  }

  // pets of a kind this sitter doesn't take can't be picked
  bool _takes(PetItem pet) {
    var animals =
        _sitter?.animal_types.map((a) => a.toLowerCase()).toList() ?? [];
    return animals.isEmpty ||
        animals.contains((pet.species ?? "").toLowerCase());
  }

  Future<void> _loadPets() async {
    try {
      var result = await BookingsRepo.getPets();
      if (!mounted) return;
      var pets = result.data ?? [];
      var allowed = pets.where(_takes).toList();
      setState(() {
        _pets = pets;
        _loadingPets = false;
        if (allowed.length == 1) _petIds = {allowed.first.id!};
      });
    } catch (e) {
      if (mounted) setState(() => _loadingPets = false);
    }
  }

  // a day in the booking the sitter isn't free , or null
  DateTime? _busyDay() {
    for (
      var day = dateOnly(_start);
      !day.isAfter(dateOnly(_end));
      day = DateTime(day.year, day.month, day.day + 1)
    ) {
      if (!_isFree(day)) return day;
    }
    return null;
  }

  String? _validate() {
    if (_service == null) return "Choose a service";
    if (_petIds.isEmpty) return "Choose at least one pet";
    if (_start.isBefore(DateTime.now())) {
      return "Pick a start time in the future";
    }
    if (!_end.isAfter(_start)) return "The end must be after the start";
    if (_end.difference(_start).inDays > 60) {
      return "A booking can be at most 60 days";
    }
    var busy = _busyDay();
    if (busy != null) {
      return "The sitter is not available on ${formatShortDate(busy)}";
    }
    return null;
  }

  Future<void> _submit() async {
    String? problem = _validate();
    if (problem != null) {
      toastInfo(msg: problem);
      return;
    }
    String? optional(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    setState(() => _saving = true);
    try {
      var result = await BookingsRepo.createBooking({
        "type": "sitter",
        "sitter_id": _sitter!.id,
        "service": _service,
        "pet_ids": _petIds.toList(),
        "start_at": _start.toUtc().toIso8601String(),
        "end_at": _end.toUtc().toIso8601String(),
        "notes": optional(_notes),
        "emergency_contact": optional(_emergency),
      });
      if (result.data == null) throw Exception(result.msg);
      toastInfo(msg: result.msg ?? "Booking request sent");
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
    var sitter = _sitter;
    if (sitter == null) {
      return Scaffold(appBar: buildAppBar(title: "Book a sitter"));
    }
    var service = _selected;
    int units = service == null ? 0 : serviceUnits(service.unit, _start, _end);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(
        title: "Book ${sitter.name?.split(" ").first ?? "sitter"}",
      ),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.only(bottom: 40.h),
              children: [
                formLabel("Service"),
                chipWrap([
                  for (var s in sitter.services)
                    selectChip(
                      label:
                          "${serviceLabel(s.service)} · ${formatPrice(s.price)}${unitLabel(s.unit)}",
                      icon: serviceIcon(s.service),
                      selected: _service == s.service,
                      onTap: () => setState(() {
                        _service = s.service;
                        _end = _defaultEnd(_start);
                      }),
                    ),
                ]),
                formLabel("For which pets?"),
                _petChips(sitter),
                ..._timeSection(),
                formLabel("Special instructions (optional)"),
                formTextField(
                  controller: _notes,
                  hintText: "Feeding amounts, habits, where the leash is...",
                  maxLines: 4,
                  maxLength: 1000,
                  onChanged: (_) {},
                ),
                formLabel("Emergency contact (optional)"),
                formTextField(
                  controller: _emergency,
                  icon: Icons.contact_phone_outlined,
                  hintText: "Name and phone, e.g. Ali 012-345 6789",
                  maxLength: 100,
                  onChanged: (_) {},
                ),
                SizedBox(height: 20.h),
                if (service != null)
                  infoCard(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: text14Normal(
                              text:
                                  "$units × ${formatPrice(service.price)}${unitLabel(service.unit)}",
                            ),
                          ),
                          Text(
                            formatPrice(units * service.price),
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryElement,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        "Pay the sitter directly. The sitter confirms the request first.",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.primaryThirdElementText,
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: 20.h),
                Center(
                  child: appButton(
                    buttonName: "Send booking request",
                    func: _saving ? null : _submit,
                  ),
                ),
              ],
            ),
            if (_saving) savingOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _petChips(SitterItem sitter) {
    if (_loadingPets) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: LinearProgressIndicator(color: AppColors.primaryElement),
      );
    }
    if (_pets.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: text14Normal(text: "Add a pet first."),
      );
    }
    var notTaken = _pets.where((p) => !_takes(p)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        chipWrap([
          for (var pet in _pets.where(_takes))
            selectChip(
              label: pet.name ?? "",
              icon: _petIds.contains(pet.id) ? Icons.check : Icons.pets,
              selected: _petIds.contains(pet.id),
              onTap: () => setState(() {
                if (!_petIds.remove(pet.id)) _petIds.add(pet.id!);
              }),
            ),
        ]),
        if (notTaken.isNotEmpty)
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
            child: Text(
              "${sitter.name?.split(" ").first ?? "This sitter"} doesn't take care of "
              "${notTaken.map((p) => p.name).join(", ")} (${notTaken.map((p) => (p.species ?? "").toLowerCase()).toSet().join(", ")}).",
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.primaryThirdElementText,
              ),
            ),
          ),
      ],
    );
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
                  DateTime initial = _firstFreeDay(
                    value.isBefore(today) ? today : value,
                  );
                  var date = await showDateCalendar(
                    context,
                    initial: initial,
                    firstDate: today,
                    lastDate: today.add(const Duration(days: 120)),
                    // the sitter's busy days can't be picked
                    selectable: _isFree,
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

    return [
      formLabel("Starts"),
      row(
        "Starts",
        _start,
        (v) => setState(() {
          var length = _end.difference(_start);
          _start = v;
          // keep the same length when the start moves
          _end = v.add(
            length.inMinutes > 0 ? length : const Duration(hours: 1),
          );
        }),
      ),
      formLabel("Ends"),
      row("Ends", _end, (v) => setState(() => _end = v)),
      if (_selected?.unit == "visit")
        Padding(
          padding: EdgeInsets.fromLTRB(20.w, 6.h, 20.w, 0),
          child: text14Normal(
            text: "One visit a day at the start time, until the end date.",
          ),
        ),
    ];
  }
}

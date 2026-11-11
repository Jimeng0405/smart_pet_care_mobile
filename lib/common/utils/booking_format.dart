import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

// labels , icons and colours for bookings , shared by every booking page

const String currency = "RM";

// RM 25 , RM 25.50
String formatPrice(double? price) {
  if (price == null) return "-";
  bool whole = price == price.roundToDouble();
  return "$currency ${whole ? price.toStringAsFixed(0) : price.toStringAsFixed(2)}";
}

// My Bookings tabs
// getters , so the labels follow the app language
List<(String value, String label)> get bookingTabs => [
  ("upcoming", tr.bkTabUpcoming),
  ("pending", tr.bkStatusPending),
  ("completed", tr.completed),
  ("cancelled", tr.bkStatusCancelled),
];

// which tab a booking is shown under
String bookingTab(String? status) {
  switch (status) {
    case "pending":
      return "pending";
    case "accepted":
    case "in_progress":
      return "upcoming";
    case "completed":
      return "completed";
    default:
      // cancelled , rejected
      return "cancelled";
  }
}

// type filter on My Bookings
List<(String value, String label, IconData icon)> get bookingTypes => [
  ("vet", tr.bkTypeVet, Icons.local_hospital_outlined),
  ("sitter", tr.bkTypeSitter, Icons.person_outline),
  ("hotel", tr.bkTypeHotel, Icons.hotel_outlined),
];

IconData bookingTypeIcon(String? type) {
  for (var t in bookingTypes) {
    if (t.$1 == type) return t.$3;
  }
  return Icons.event_note_outlined;
}

String bookingTypeLabel(String? type) {
  for (var t in bookingTypes) {
    if (t.$1 == type) return t.$2;
  }
  return tr.bkTypeBooking;
}

// vet / hotel are booked by phone , so accepted reads "Booked"
String bookingStatusLabel(String? status, {String? type}) {
  switch (status) {
    case "pending":
      return tr.bkStatusPending;
    case "accepted":
      return type == "sitter" ? tr.bkStatusAccepted : tr.bkStatusBooked;
    case "rejected":
      return tr.bkStatusRejected;
    case "in_progress":
      return tr.bkStatusInProgress;
    case "completed":
      return tr.completed;
    case "cancelled":
      return tr.bkStatusCancelled;
    default:
      return status ?? "";
  }
}

Color bookingStatusColor(String? status) {
  switch (status) {
    case "pending":
      return const Color.fromARGB(255, 230, 145, 30);
    case "accepted":
      return AppColors.primaryElement;
    case "in_progress":
      return const Color.fromARGB(255, 0, 150, 170);
    case "completed":
      return AppColors.primaryElementStatus;
    default:
      // cancelled , rejected
      return AppColors.primaryElementError;
  }
}

IconData bookingStatusIcon(String? status) {
  switch (status) {
    case "pending":
      return Icons.hourglass_top;
    case "accepted":
      return Icons.check_circle_outline;
    case "in_progress":
      return Icons.directions_walk;
    case "completed":
      return Icons.task_alt;
    default:
      return Icons.cancel_outlined;
  }
}

// sitter services
List<(String value, String label, IconData icon)> get sitterServices => [
  ("home_visit", tr.svcHomeVisit, Icons.home_outlined),
  ("feeding", tr.typeFeeding, Icons.restaurant_outlined),
  ("walking", tr.svcWalking, Icons.directions_walk),
  ("overnight", tr.svcOvernight, Icons.nightlight_outlined),
  ("sitter_place", tr.svcSitterPlace, Icons.cottage_outlined),
];

String serviceLabel(String? service) {
  for (var s in sitterServices) {
    if (s.$1 == service) return s.$2;
  }
  return service ?? "";
}

IconData serviceIcon(String? service) {
  for (var s in sitterServices) {
    if (s.$1 == service) return s.$3;
  }
  return Icons.pets;
}

// /hour , /night , /visit
String unitLabel(String unit) =>
    "/${switch (unit) {
      "hour" => tr.unitHour,
      "night" => tr.unitNight,
      "visit" => tr.unitVisit,
      "day" => tr.unitDay,
      _ => unit,
    }}";

// animal types for the sitter filter
List<(String value, String label)> get animalTypes => [
  ("dog", tr.animalDogs),
  ("cat", tr.animalCats),
  ("rabbit", tr.animalRabbits),
  ("bird", tr.animalBirds),
  ("hamster", tr.animalHamsters),
];

String animalLabel(String animal) {
  for (var a in animalTypes) {
    if (a.$1 == animal.toLowerCase()) return a.$2;
  }
  return animal.isEmpty
      ? animal
      : animal[0].toUpperCase() + animal.substring(1);
}

// when of a booking , exp : "Thu, 5 Nov · 9:00 AM - 11:00 AM" , "5 Nov - 8 Nov"
String bookingWhen(BookingItem booking) {
  DateTime? start = booking.startAtLocal;
  DateTime? end = booking.endAtLocal;
  if (start == null) return "";
  if (end == null) return formatDayTime(start);
  if (isSameDay(start, end)) {
    return "${formatDayLabel(start)} · ${formatTime(start)} - ${formatTime(end)}";
  }
  return "${formatDayTime(start)}  →  ${formatDayTime(end)}";
}

// the name shown on a booking card : the place , the sitter , or the owner (sitter view)
String bookingCounterpart(BookingItem booking) {
  if (booking.type != "sitter") return booking.place_name ?? "";
  if (booking.isSitterView) return booking.owner_name ?? tr.petOwner;
  return booking.sitter_name ?? tr.bkTypeSitter;
}

// main line of a booking card
String bookingTitle(BookingItem booking) {
  if (booking.type == "sitter") return serviceLabel(booking.service);
  if (booking.title != null && booking.title!.isNotEmpty) return booking.title!;
  return booking.type == "vet" ? tr.typeAppointment : tr.hotelStay;
}

// 4.7 ★ (12)
String ratingText(double rating, int count) {
  if (count == 0) return tr.ratingNew;
  return "${rating.toStringAsFixed(1)} ($count)";
}

// 2.4 km , 850 m
String formatDistance(double? km) {
  if (km == null) return "";
  if (km < 1) return "${(km * 1000).round()} m";
  return "${km.toStringAsFixed(km < 10 ? 1 : 0)} km";
}

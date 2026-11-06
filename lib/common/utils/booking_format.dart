import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/models/entities.dart';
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
const List<(String value, String label)> bookingTabs = [
  ("upcoming", "Upcoming"),
  ("pending", "Pending"),
  ("completed", "Completed"),
  ("cancelled", "Cancelled"),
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
const List<(String value, String label, IconData icon)> bookingTypes = [
  ("vet", "Vet", Icons.local_hospital_outlined),
  ("sitter", "Sitter", Icons.person_outline),
  ("hotel", "Hotel", Icons.hotel_outlined),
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
  return "Booking";
}

// vet / hotel are booked by phone , so accepted reads "Booked"
String bookingStatusLabel(String? status, {String? type}) {
  switch (status) {
    case "pending":
      return "Pending";
    case "accepted":
      return type == "sitter" ? "Accepted" : "Booked";
    case "rejected":
      return "Rejected";
    case "in_progress":
      return "In progress";
    case "completed":
      return "Completed";
    case "cancelled":
      return "Cancelled";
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
const List<(String value, String label, IconData icon)> sitterServices = [
  ("home_visit", "Home visit", Icons.home_outlined),
  ("feeding", "Feeding", Icons.restaurant_outlined),
  ("walking", "Walking", Icons.directions_walk),
  ("overnight", "Overnight", Icons.nightlight_outlined),
  ("sitter_place", "Sitter's place", Icons.cottage_outlined),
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
String unitLabel(String unit) => "/$unit";

// animal types for the sitter filter
const List<(String value, String label)> animalTypes = [
  ("dog", "Dogs"),
  ("cat", "Cats"),
  ("rabbit", "Rabbits"),
  ("bird", "Birds"),
  ("hamster", "Hamsters"),
];

String animalLabel(String animal) {
  for (var a in animalTypes) {
    if (a.$1 == animal.toLowerCase()) return a.$2;
  }
  return animal.isEmpty
      ? animal
      : animal[0].toUpperCase() + animal.substring(1);
}

// vet services we can tell from the map data
const List<(String value, String label)> vetServices = [
  ("vaccination", "Vaccination"),
  ("surgery", "Surgery"),
  ("24_hour", "24-hour"),
  ("exotic", "Exotic"),
];

String vetServiceLabel(String service) {
  for (var s in vetServices) {
    if (s.$1 == service) return s.$2;
  }
  return service;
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
  if (booking.isSitterView) return booking.owner_name ?? "Pet owner";
  return booking.sitter_name ?? "Sitter";
}

// main line of a booking card
String bookingTitle(BookingItem booking) {
  if (booking.type == "sitter") return serviceLabel(booking.service);
  if (booking.title != null && booking.title!.isNotEmpty) return booking.title!;
  return booking.type == "vet" ? "Vet visit" : "Hotel stay";
}

// 4.7 ★ (12)
String ratingText(double rating, int count) {
  if (count == 0) return "New";
  return "${rating.toStringAsFixed(1)} ($count)";
}

// 2.4 km , 850 m
String formatDistance(double? km) {
  if (km == null) return "";
  if (km < 1) return "${(km * 1000).round()} m";
  return "${km.toStringAsFixed(km < 10 ? 1 : 0)} km";
}

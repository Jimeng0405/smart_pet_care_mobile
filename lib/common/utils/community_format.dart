import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

// labels for the Community pages (Lost & Found , Stray Adoption)

// what the server accepts , in chip order
const communitySpecies = ["dog", "cat", "rabbit", "hamster", "other"];

String communitySpeciesLabel(String? species) => switch (species) {
  "dog" => "Dog",
  "cat" => "Cat",
  "rabbit" => "Rabbit",
  "hamster" => "Hamster",
  _ => "Other",
};

IconData communitySpeciesIcon(String? species) => switch (species) {
  "rabbit" || "hamster" => Icons.cruelty_free_outlined,
  _ => Icons.pets,
};

const communityGenders = ["male", "female", "unknown"];

String communityGenderLabel(String? gender) => switch (gender) {
  "male" => "Male",
  "female" => "Female",
  _ => "Unknown",
};

IconData communityGenderIcon(String? gender) => switch (gender) {
  "male" => Icons.male,
  "female" => Icons.female,
  _ => Icons.question_mark,
};

// the server's ?age= groups , in months : baby < 12 , young < 36 , adult < 96 , senior
const adoptionAgeGroups = ["baby", "young", "adult", "senior"];

String ageGroupLabel(String group) => switch (group) {
  "baby" => "Under 1 yr",
  "young" => "1-3 yrs",
  "adult" => "3-8 yrs",
  _ => "8+ yrs",
};

// estimated age , exp : ~4 months , ~1.5 years , ~3 years
String estimatedAge(int months) {
  if (months < 1) return "Under 1 month";
  if (months < 12) return "~$months ${months == 1 ? 'month' : 'months'}";
  int years = months ~/ 12;
  int rest = months % 12;
  if (rest >= 6 && years < 3) return "~$years.5 years";
  return "~$years ${years == 1 ? 'year' : 'years'}";
}

// temperament tags , what the server accepts
const temperamentTags = [
  "friendly",
  "playful",
  "affectionate",
  "calm",
  "shy",
  "energetic",
  "independent",
  "good_with_kids",
  "good_with_dogs",
  "good_with_cats",
  "house_trained",
];

String temperamentLabel(String tag) => switch (tag) {
  "friendly" => "Friendly",
  "playful" => "Playful",
  "affectionate" => "Affectionate",
  "calm" => "Calm",
  "shy" => "Shy",
  "energetic" => "Energetic",
  "independent" => "Independent",
  "good_with_kids" => "Good with kids",
  "good_with_dogs" => "Good with dogs",
  "good_with_cats" => "Good with cats",
  "house_trained" => "House trained",
  _ => tag,
};

// distance filter choices , km
const distanceChoices = [1.0, 5.0, 10.0, 25.0, 50.0];

// "last seen within" choices , days
const lastSeenChoices = [1, 3, 7, 30];

String lastSeenChoiceLabel(int days) => switch (days) {
  1 => "24 hours",
  3 => "3 days",
  7 => "7 days",
  _ => "30 days",
};

// 0.8 km , 12 km
String distanceText(double km) {
  if (km < 1) return "${(km * 1000).round()} m";
  if (km < 10) return "${km.toStringAsFixed(1)} km";
  return "${km.round()} km";
}

String kmChoiceLabel(double km) => "${km.round()} km";

// Last seen 3 hours ago , Last seen yesterday , Last seen Thu, 5 Nov
String lastSeenAgo(DateTime date) {
  Duration diff = DateTime.now().difference(date);
  if (diff.inMinutes < 60) {
    int m = diff.inMinutes < 1 ? 1 : diff.inMinutes;
    return "$m min ago";
  }
  if (diff.inHours < 24) {
    return "${diff.inHours} ${diff.inHours == 1 ? 'hour' : 'hours'} ago";
  }
  int days = dateOnly(DateTime.now()).difference(dateOnly(date)).inDays;
  if (days == 1) return "Yesterday";
  if (days < 7) return "$days days ago";
  return date.year == DateTime.now().year
      ? formatShortDate(date)
      : formatFullDate(date);
}

// <prefix> 3 hours ago , <prefix> yesterday , <prefix> on Thu, 5 Nov
String _agoSentence(String prefix, DateTime date) {
  String ago = lastSeenAgo(date);
  if (ago == "Yesterday") return "$prefix yesterday";
  if (ago.endsWith("ago")) return "$prefix $ago";
  return "$prefix on $ago";
}

// Last seen 3 hours ago , Last seen yesterday , Last seen on Thu, 5 Nov
String lastSeenText(DateTime date) => _agoSentence("Last seen", date);

// Posted 3 hours ago , ...
String postedText(DateTime date) => _agoSentence("Posted", date);

// Thu, 5 Nov 2026 · 3:20 PM
String formatDateAndTime(DateTime date) =>
    "${formatFullDate(date)} · ${formatTime(date)}";

// the owner sees when an open post goes away , exp : Auto-deletes in 12 days
String expiresInText(DateTime expiresAt) {
  int days = expiresAt.difference(DateTime.now()).inHours ~/ 24;
  if (days <= 0) return "Auto-deletes within a day";
  return "Auto-deletes in $days ${days == 1 ? 'day' : 'days'}";
}

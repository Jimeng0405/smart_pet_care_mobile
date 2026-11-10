import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

// labels for the Community pages (Lost & Found , Stray Adoption)

// what the server accepts , in chip order
const communitySpecies = ["dog", "cat", "rabbit", "hamster", "other"];

String communitySpeciesLabel(String? species) => switch (species) {
  "dog" => tr.speciesDog,
  "cat" => tr.speciesCat,
  "rabbit" => tr.speciesRabbit,
  "hamster" => tr.speciesHamster,
  _ => tr.speciesOther,
};

IconData communitySpeciesIcon(String? species) => switch (species) {
  "rabbit" || "hamster" => Icons.cruelty_free_outlined,
  _ => Icons.pets,
};

const communityGenders = ["male", "female", "unknown"];

String communityGenderLabel(String? gender) => switch (gender) {
  "male" => tr.genderMale,
  "female" => tr.genderFemale,
  _ => tr.genderUnknown,
};

IconData communityGenderIcon(String? gender) => switch (gender) {
  "male" => Icons.male,
  "female" => Icons.female,
  _ => Icons.question_mark,
};

// the server's ?age= groups , in months : baby < 12 , young < 36 , adult < 96 , senior
const adoptionAgeGroups = ["baby", "young", "adult", "senior"];

String ageGroupLabel(String group) => switch (group) {
  "baby" => tr.ageGroupBaby,
  "young" => tr.ageGroupYoung,
  "adult" => tr.ageGroupAdult,
  _ => tr.ageGroupSenior,
};

// estimated age , exp : ~4 months , ~1.5 years , ~3 years
String estimatedAge(int months) {
  if (months < 1) return tr.ageUnderOneMonth;
  if (months < 12) return tr.ageAboutMonths(months);
  int years = months ~/ 12;
  int rest = months % 12;
  if (rest >= 6 && years < 3) return tr.ageAboutYearsHalf(years);
  return tr.ageAboutYears(years);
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
  "friendly" => tr.tagFriendly,
  "playful" => tr.tagPlayful,
  "affectionate" => tr.tagAffectionate,
  "calm" => tr.tagCalm,
  "shy" => tr.tagShy,
  "energetic" => tr.tagEnergetic,
  "independent" => tr.tagIndependent,
  "good_with_kids" => tr.tagGoodWithKids,
  "good_with_dogs" => tr.tagGoodWithDogs,
  "good_with_cats" => tr.tagGoodWithCats,
  "house_trained" => tr.tagHouseTrained,
  _ => tag,
};

// distance filter choices , km
const distanceChoices = [1.0, 5.0, 10.0, 25.0, 50.0];

// "last seen within" choices , days
const lastSeenChoices = [1, 3, 7, 30];

String lastSeenChoiceLabel(int days) => switch (days) {
  1 => tr.hours24,
  _ => tr.daysCount(days),
};

// 0.8 km , 12 km
String distanceText(double km) {
  if (km < 1) return "${(km * 1000).round()} m";
  if (km < 10) return "${km.toStringAsFixed(1)} km";
  return "${km.round()} km";
}

String kmChoiceLabel(double km) => "${km.round()} km";

// 3 hours ago , yesterday , or null when it is older than a week (then a date is shown)
String? _agoPhrase(DateTime date) {
  Duration diff = DateTime.now().difference(date);
  if (diff.inMinutes < 60) {
    return tr.minutesAgo(diff.inMinutes < 1 ? 1 : diff.inMinutes);
  }
  if (diff.inHours < 24) return tr.hoursAgo(diff.inHours);
  int days = dateOnly(DateTime.now()).difference(dateOnly(date)).inDays;
  if (days == 1) return tr.yesterdayLower;
  if (days < 7) return tr.daysAgo(days);
  return null;
}

String _dateText(DateTime date) => date.year == DateTime.now().year
    ? formatShortDate(date)
    : formatFullDate(date);

// Last seen 3 hours ago , Last seen yesterday , Last seen on Thu, 5 Nov
String lastSeenText(DateTime date) {
  String? ago = _agoPhrase(date);
  return ago != null ? tr.lastSeenAgo(ago) : tr.lastSeenOn(_dateText(date));
}

// Posted 3 hours ago , ...
String postedText(DateTime date) {
  String? ago = _agoPhrase(date);
  return ago != null ? tr.postedAgo(ago) : tr.postedOn(_dateText(date));
}

// Thu, 5 Nov 2026 · 3:20 PM
String formatDateAndTime(DateTime date) =>
    "${formatFullDate(date)} · ${formatTime(date)}";

// the owner sees when an open post goes away , exp : Auto-deletes in 12 days
String expiresInText(DateTime expiresAt) {
  int days = expiresAt.difference(DateTime.now()).inHours ~/ 24;
  if (days <= 0) return tr.autoDeletesWithinDay;
  return tr.autoDeletesInDays(days);
}

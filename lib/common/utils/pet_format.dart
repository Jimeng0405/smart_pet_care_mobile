import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// species chips on the pet form , value is what the server stores
const petSpecies = ["dog", "cat", "rabbit", "hamster", "other"];

String speciesLabel(String? species) {
  switch (species) {
    case "dog":
      return tr.speciesDog;
    case "cat":
      return tr.speciesCat;
    case "rabbit":
      return tr.speciesRabbit;
    case "hamster":
      return tr.speciesHamster;
    default:
      return tr.speciesOther;
  }
}

IconData speciesIcon(String? species) {
  switch (species) {
    case "rabbit":
    case "hamster":
      return Icons.cruelty_free_outlined;
    default:
      return Icons.pets;
  }
}

const petGenders = ["male", "female", "unknown"];

String genderLabel(String? gender) {
  switch (gender) {
    case "male":
      return tr.genderMale;
    case "female":
      return tr.genderFemale;
    default:
      return tr.genderUnknown;
  }
}

IconData genderIcon(String? gender) {
  switch (gender) {
    case "male":
      return Icons.male;
    case "female":
      return Icons.female;
    default:
      return Icons.help_outline;
  }
}

// 4.5 kg , no trailing .0
String weightText(double weight) {
  String number = weight == weight.roundToDouble()
      ? weight.toStringAsFixed(0)
      : weight.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');
  return "$number kg";
}

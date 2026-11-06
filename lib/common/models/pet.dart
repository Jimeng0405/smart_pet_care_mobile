import 'package:smart_pet_care/common/utils/app_locale.dart';

// GET /pets response
class PetListResponseEntity {
  int? code;
  String? msg;
  List<PetItem>? data;

  PetListResponseEntity({this.code, this.msg, this.data});

  factory PetListResponseEntity.fromJson(Map<String, dynamic> json) {
    return PetListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null
          ? null
          : List<PetItem>.from(
              (json["data"] as List).map((x) => PetItem.fromJson(x)),
            ),
    );
  }
}

// GET /pets/:id , POST / PUT /pets response
class PetResponseEntity {
  int? code;
  String? msg;
  PetItem? data;

  PetResponseEntity({this.code, this.msg, this.data});

  factory PetResponseEntity.fromJson(Map<String, dynamic> json) {
    return PetResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null ? null : PetItem.fromJson(json["data"]),
    );
  }
}

class PetItem {
  int? id;
  String? name;
  // dog , cat , rabbit , hamster , other
  String? species;
  String? breed;
  // male , female , unknown
  String gender;
  // 'YYYY-MM-DD'
  String? dob;
  double? weight_kg;
  String? photo_url;
  // the QR tag : its random id and the public page it opens
  String? qr_id;
  String? qr_url;
  // lost mode : the public page shows a red banner + lost_message
  bool lost;
  String? lost_message;
  // false = the public page hides the owner's contact buttons
  bool qr_show_contact;

  PetItem({
    this.id,
    this.name,
    this.species,
    this.breed,
    this.gender = "unknown",
    this.dob,
    this.weight_kg,
    this.photo_url,
    this.qr_id,
    this.qr_url,
    this.lost = false,
    this.lost_message,
    this.qr_show_contact = true,
  });

  factory PetItem.fromJson(Map<String, dynamic> json) {
    return PetItem(
      id: json["id"],
      name: json["name"],
      species: json["species"],
      breed: json["breed"],
      gender: json["gender"] ?? "unknown",
      dob: json["dob"],
      weight_kg: (json["weight_kg"] as num?)?.toDouble(),
      photo_url: json["photo_url"],
      qr_id: json["qr_id"],
      qr_url: json["qr_url"],
      lost: json["lost"] ?? false,
      lost_message: json["lost_message"],
      qr_show_contact: json["qr_show_contact"] ?? true,
    );
  }

  DateTime? get dobDate => dob == null ? null : DateTime.tryParse(dob!);

  // age from dob , exp : "2 yrs 3 mos" , "8 mos" , "12 days"
  String get ageText {
    if (dob == null) return tr.ageUnknown;
    DateTime? birth = DateTime.tryParse(dob!);
    if (birth == null) return tr.ageUnknown;

    DateTime now = DateTime.now();
    int months = (now.year - birth.year) * 12 + now.month - birth.month;
    // the birthday of this month has not come yet
    if (now.day < birth.day) months--;
    if (months < 0) return tr.ageUnknown;

    if (months == 0) {
      int days = now.difference(birth).inDays;
      return tr.ageDays(days);
    }

    int years = months ~/ 12;
    int restMonths = months % 12;
    String yearText = tr.ageYears(years);
    String monthText = tr.ageMonths(restMonths);
    if (years == 0) return monthText;
    if (restMonths == 0) return yearText;
    return "$yearText $monthText";
  }
}

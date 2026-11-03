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

class PetItem {
  int? id;
  String? name;
  String? species;
  String? breed;
  // 'YYYY-MM-DD'
  String? dob;
  String? photo_url;

  PetItem({
    this.id,
    this.name,
    this.species,
    this.breed,
    this.dob,
    this.photo_url,
  });

  factory PetItem.fromJson(Map<String, dynamic> json) {
    return PetItem(
      id: json["id"],
      name: json["name"],
      species: json["species"],
      breed: json["breed"],
      dob: json["dob"],
      photo_url: json["photo_url"],
    );
  }

  // age from dob , exp : "2 yrs 3 mos" , "8 mos" , "12 days"
  String get ageText {
    if (dob == null) return "Age unknown";
    DateTime? birth = DateTime.tryParse(dob!);
    if (birth == null) return "Age unknown";

    DateTime now = DateTime.now();
    int months = (now.year - birth.year) * 12 + now.month - birth.month;
    // the birthday of this month has not come yet
    if (now.day < birth.day) months--;
    if (months < 0) return "Age unknown";

    if (months == 0) {
      int days = now.difference(birth).inDays;
      return days == 1 ? "1 day" : "$days days";
    }

    int years = months ~/ 12;
    int restMonths = months % 12;
    String yearText = years == 1 ? "1 yr" : "$years yrs";
    String monthText = restMonths == 1 ? "1 mo" : "$restMonths mos";
    if (years == 0) return monthText;
    if (restMonths == 0) return yearText;
    return "$yearText $monthText";
  }
}

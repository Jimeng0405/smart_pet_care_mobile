// GET /pets/:id/vaccinations response
class VaccinationListResponseEntity {
  int? code;
  String? msg;
  List<VaccinationItem>? data;

  VaccinationListResponseEntity({this.code, this.msg, this.data});

  factory VaccinationListResponseEntity.fromJson(Map<String, dynamic> json) {
    return VaccinationListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null
          ? null
          : List<VaccinationItem>.from(
              (json["data"] as List).map((x) => VaccinationItem.fromJson(x)),
            ),
    );
  }
}

// one dose of a vaccine a pet got
class VaccinationItem {
  int? id;
  int? pet_id;
  String? vaccine;
  // 'YYYY-MM-DD'
  String? date_given;
  // 'YYYY-MM-DD' , the next dose / booster , null = none
  String? next_due;
  String? notes;
  // a reminder for next_due is still active
  bool has_reminder;

  VaccinationItem({
    this.id,
    this.pet_id,
    this.vaccine,
    this.date_given,
    this.next_due,
    this.notes,
    this.has_reminder = false,
  });

  factory VaccinationItem.fromJson(Map<String, dynamic> json) {
    return VaccinationItem(
      id: json["id"],
      pet_id: json["pet_id"],
      vaccine: json["vaccine"],
      date_given: json["date_given"],
      next_due: json["next_due"],
      notes: json["notes"],
      has_reminder: json["has_reminder"] ?? false,
    );
  }

  DateTime? get dateGiven =>
      date_given == null ? null : DateTime.tryParse(date_given!);

  DateTime? get nextDue =>
      next_due == null ? null : DateTime.tryParse(next_due!);

  // the next dose is today or already passed
  bool get isDue {
    DateTime? due = nextDue;
    if (due == null) return false;
    DateTime now = DateTime.now();
    return !due.isAfter(DateTime(now.year, now.month, now.day));
  }
}

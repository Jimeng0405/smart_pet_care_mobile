import 'package:smart_pet_care/common/models/task.dart';

// GET /reminders response
class ReminderListResponseEntity {
  int? code;
  String? msg;
  List<ReminderItem>? data;

  ReminderListResponseEntity({this.code, this.msg, this.data});

  factory ReminderListResponseEntity.fromJson(Map<String, dynamic> json) {
    return ReminderListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null
          ? null
          : ReminderItem.listFromJson(json["data"]),
    );
  }
}

// GET /reminders/occurrences response
class OccurrenceListResponseEntity {
  int? code;
  String? msg;
  List<TaskItem>? data;

  OccurrenceListResponseEntity({this.code, this.msg, this.data});

  factory OccurrenceListResponseEntity.fromJson(Map<String, dynamic> json) {
    var data = json["data"];
    return OccurrenceListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: data == null
          ? null
          : List<TaskItem>.from(
              (data["occurrences"] as List).map((x) => TaskItem.fromJson(x)),
            ),
    );
  }
}

// GET /reminders/history response
// completed / missed -> occurrences , deleted -> reminders
class ReminderHistoryResponseEntity {
  int? code;
  String? msg;
  List<TaskItem> occurrences;
  List<ReminderItem> reminders;

  ReminderHistoryResponseEntity({
    this.code,
    this.msg,
    this.occurrences = const [],
    this.reminders = const [],
  });

  factory ReminderHistoryResponseEntity.fromJson(Map<String, dynamic> json) {
    var data = json["data"];
    List items = data?["items"] ?? [];
    bool deleted = data?["status"] == "deleted";
    return ReminderHistoryResponseEntity(
      code: json["code"],
      msg: json["msg"],
      occurrences: deleted
          ? []
          : List<TaskItem>.from(items.map((x) => TaskItem.fromJson(x))),
      reminders: deleted ? ReminderItem.listFromJson(items) : [],
    );
  }
}

// one care schedule of one pet (POST /reminders with several pets makes one per pet)
class ReminderItem {
  int? id;
  // same for the copies made for several pets at once
  String? group_id;
  int? pet_id;
  String? pet_name;
  String? title;
  // feeding , medication , grooming , bath , nail , vaccination , deworming , walk , appointment , other
  String? type;
  String? notes;
  String? location;
  String? portion;
  String? dose;
  // ISO , first time it is due
  String? start_at;
  // none , daily , weekly , monthly , interval
  String repeat;
  // interval : every N days
  int? repeat_every;
  // weekly : 0 = Sun ... 6 = Sat , empty = the weekday of start_at
  List<int> repeat_days;
  // 'YYYY-MM-DD' , last day it repeats on
  String? end_date;
  // next time it is still waiting to be done , null when nothing is coming up
  String? next_due_at;
  String? next_scheduled_for;
  String? deleted_at;

  ReminderItem({
    this.id,
    this.group_id,
    this.pet_id,
    this.pet_name,
    this.title,
    this.type,
    this.notes,
    this.location,
    this.portion,
    this.dose,
    this.start_at,
    this.repeat = "none",
    this.repeat_every,
    this.repeat_days = const [],
    this.end_date,
    this.next_due_at,
    this.next_scheduled_for,
    this.deleted_at,
  });

  factory ReminderItem.fromJson(Map<String, dynamic> json) {
    return ReminderItem(
      id: json["id"],
      group_id: json["group_id"],
      pet_id: json["pet_id"],
      pet_name: json["pet_name"],
      title: json["title"],
      type: json["type"],
      notes: json["notes"],
      location: json["location"],
      portion: json["portion"],
      dose: json["dose"],
      start_at: json["start_at"],
      repeat: json["repeat"] ?? "none",
      repeat_every: json["repeat_every"],
      repeat_days: json["repeat_days"] == null
          ? []
          : List<int>.from(json["repeat_days"]),
      end_date: json["end_date"],
      next_due_at: json["next_due_at"],
      next_scheduled_for: json["next_scheduled_for"],
      deleted_at: json["deleted_at"],
    );
  }

  static List<ReminderItem> listFromJson(dynamic list) {
    if (list == null) return [];
    return List<ReminderItem>.from(
      (list as List).map((x) => ReminderItem.fromJson(x)),
    );
  }

  DateTime? get startAtLocal =>
      start_at == null ? null : DateTime.tryParse(start_at!)?.toLocal();

  DateTime? get nextDueLocal =>
      next_due_at == null ? null : DateTime.tryParse(next_due_at!)?.toLocal();

  DateTime? get deletedAtLocal =>
      deleted_at == null ? null : DateTime.tryParse(deleted_at!)?.toLocal();

  DateTime? get endDate =>
      end_date == null ? null : DateTime.tryParse(end_date!);

  // the next occurrence as a task , so the same actions (done , skip , snooze ...) work on it
  TaskItem? get nextTask {
    if (next_due_at == null) return null;
    DateTime? due = nextDueLocal;
    return TaskItem(
      id: "$id-$next_scheduled_for",
      reminder_id: id,
      pet_id: pet_id,
      pet_name: pet_name,
      title: title,
      type: type,
      notes: notes,
      location: location,
      portion: portion,
      dose: dose,
      repeat: repeat,
      scheduled_for: next_scheduled_for,
      due_at: next_due_at,
      rescheduled:
          next_scheduled_for != null && next_scheduled_for != next_due_at,
      overdue: due != null && due.isBefore(DateTime.now()),
    );
  }

  // body of POST / PUT /reminders
  // (pet_ids for create , pet_id for edit are added by the caller)
  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "type": type,
      "notes": notes,
      "location": location,
      "portion": portion,
      "dose": dose,
      "start_at": start_at,
      "repeat": repeat,
      "repeat_every": repeat_every,
      "repeat_days": repeat_days,
      "end_date": end_date,
    };
  }
}

// GET /tasks response
class TaskListResponseEntity {
  int? code;
  String? msg;
  TaskListData? data;

  TaskListResponseEntity({this.code, this.msg, this.data});

  factory TaskListResponseEntity.fromJson(Map<String, dynamic> json) {
    return TaskListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null ? null : TaskListData.fromJson(json["data"]),
    );
  }
}

class TaskListData {
  String? date;
  List<TaskItem> tasks;
  List<TaskItem> upcoming_appointments;

  TaskListData({
    this.date,
    this.tasks = const [],
    this.upcoming_appointments = const [],
  });

  factory TaskListData.fromJson(Map<String, dynamic> json) {
    return TaskListData(
      date: json["date"],
      tasks: _taskList(json["tasks"]),
      upcoming_appointments: _taskList(json["upcoming_appointments"]),
    );
  }

  static List<TaskItem> _taskList(dynamic list) {
    if (list == null) return [];
    return List<TaskItem>.from((list as List).map((x) => TaskItem.fromJson(x)));
  }
}

// one occurrence of a reminder (a daily reminder gives one task per day)
class TaskItem {
  String? id;
  int? reminder_id;
  int? pet_id;
  String? pet_name;
  String? title;
  // feeding , medication , grooming , bath , nail , vaccination , deworming , walk , appointment , other
  String? type;
  String? notes;
  String? location;
  // feeding portion , medication dose
  String? portion;
  String? dose;
  String? repeat;
  // ISO time of the original occurrence , send it back as scheduled_for when logging
  String? scheduled_for;
  // ISO time it is really due (differs from scheduled_for when rescheduled)
  String? due_at;
  // pending , done , skipped
  String status;
  bool done;
  bool skipped;
  bool rescheduled;
  bool overdue;
  // history : when it was ticked / skipped
  String? logged_at;

  TaskItem({
    this.id,
    this.reminder_id,
    this.pet_id,
    this.pet_name,
    this.title,
    this.type,
    this.notes,
    this.location,
    this.portion,
    this.dose,
    this.repeat,
    this.scheduled_for,
    this.due_at,
    this.status = "pending",
    this.done = false,
    this.skipped = false,
    this.rescheduled = false,
    this.overdue = false,
    this.logged_at,
  });

  factory TaskItem.fromJson(Map<String, dynamic> json) {
    return TaskItem(
      id: json["id"],
      reminder_id: json["reminder_id"],
      pet_id: json["pet_id"],
      pet_name: json["pet_name"],
      title: json["title"],
      type: json["type"],
      notes: json["notes"],
      location: json["location"],
      portion: json["portion"],
      dose: json["dose"],
      repeat: json["repeat"],
      scheduled_for: json["scheduled_for"],
      due_at: json["due_at"],
      status: json["status"] ?? "pending",
      done: json["done"] ?? false,
      skipped: json["skipped"] ?? false,
      rescheduled: json["rescheduled"] ?? false,
      overdue: json["overdue"] ?? false,
      logged_at: json["logged_at"],
    );
  }

  DateTime? get dueAtLocal =>
      due_at == null ? null : DateTime.tryParse(due_at!)?.toLocal();

  DateTime? get loggedAtLocal =>
      logged_at == null ? null : DateTime.tryParse(logged_at!)?.toLocal();

  // older servers only sent due_at
  String? get logScheduledFor => scheduled_for ?? due_at;

  // ticked or skipped , nothing left to do
  bool get isClosed => done || skipped;

  TaskItem copyWith({bool? done, bool? skipped, bool? overdue}) {
    bool newDone = done ?? this.done;
    bool newSkipped = skipped ?? this.skipped;
    return TaskItem(
      id: id,
      reminder_id: reminder_id,
      pet_id: pet_id,
      pet_name: pet_name,
      title: title,
      type: type,
      notes: notes,
      location: location,
      portion: portion,
      dose: dose,
      repeat: repeat,
      scheduled_for: scheduled_for,
      due_at: due_at,
      status: newDone
          ? "done"
          : newSkipped
          ? "skipped"
          : "pending",
      done: newDone,
      skipped: newSkipped,
      rescheduled: rescheduled,
      overdue: overdue ?? this.overdue,
      logged_at: logged_at,
    );
  }
}

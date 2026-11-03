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
  // feeding , medication , vaccination , grooming , walk , appointment , other
  String? type;
  String? notes;
  String? location;
  String? repeat;
  // ISO time from the server , send it back as scheduled_for when ticking
  String? due_at;
  bool done;
  bool overdue;

  TaskItem({
    this.id,
    this.reminder_id,
    this.pet_id,
    this.pet_name,
    this.title,
    this.type,
    this.notes,
    this.location,
    this.repeat,
    this.due_at,
    this.done = false,
    this.overdue = false,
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
      repeat: json["repeat"],
      due_at: json["due_at"],
      done: json["done"] ?? false,
      overdue: json["overdue"] ?? false,
    );
  }

  DateTime? get dueAtLocal =>
      due_at == null ? null : DateTime.tryParse(due_at!)?.toLocal();

  TaskItem copyWith({bool? done, bool? overdue}) {
    return TaskItem(
      id: id,
      reminder_id: reminder_id,
      pet_id: pet_id,
      pet_name: pet_name,
      title: title,
      type: type,
      notes: notes,
      location: location,
      repeat: repeat,
      due_at: due_at,
      done: done ?? this.done,
      overdue: overdue ?? this.overdue,
    );
  }
}

import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';

class HomeRepo {
  // GET /pets -> pets table
  static Future<PetListResponseEntity> getPets() async {
    var response = await HttpUtil().get('pets');
    return PetListResponseEntity.fromJson(response);
  }

  // GET /tasks?date=today -> reminders , reminder_logs
  // send the phone's own date + offset , so "today" matches the phone and not the server
  static Future<TaskListResponseEntity> getTodayTasks({int? petId}) async {
    DateTime now = DateTime.now();
    var response = await HttpUtil().get(
      'tasks',
      queryParameters: {
        "date": formatApiDate(now),
        "tz_offset": now.timeZoneOffset.inMinutes,
        "pet_id": ?petId,
      },
    );
    return TaskListResponseEntity.fromJson(response);
  }

  // GET /reminders?pet_id= -> reminders ("My reminders" section)
  static Future<ReminderListResponseEntity> getReminders({int? petId}) {
    return RemindersRepo.getReminders(petId: petId);
  }

  // badges on the home header
  // TODO : return the real counts once chat (unread messages) and the notification center exist
  static Future<({int messages, int notifications})> getUnreadCounts() async {
    return (messages: 0, notifications: 0);
  }

  // tick : add a reminder_logs row for this occurrence
  static Future<void> completeTask(TaskItem task) async {
    await HttpUtil().post(
      'tasks/complete',
      data: {"reminder_id": task.reminder_id, "scheduled_for": task.due_at},
    );
  }

  // untick : remove that reminder_logs row
  static Future<void> uncompleteTask(TaskItem task) async {
    await HttpUtil().post(
      'tasks/uncomplete',
      data: {"reminder_id": task.reminder_id, "scheduled_for": task.due_at},
    );
  }
}

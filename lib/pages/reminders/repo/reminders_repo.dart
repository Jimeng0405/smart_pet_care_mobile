import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

// every call sends the phone's offset , so "today" and the time of day follow the phone
int get _tzOffset => DateTime.now().timeZoneOffset.inMinutes;

class RemindersRepo {
  // GET /pets -> pets table (pet filter + "for which pets" on the form)
  static Future<PetListResponseEntity> getPets() async {
    var response = await HttpUtil().get('pets');
    return PetListResponseEntity.fromJson(response);
  }

  // GET /reminders -> reminders (+ next due time)
  static Future<ReminderListResponseEntity> getReminders({int? petId}) async {
    var response = await HttpUtil().get(
      'reminders',
      queryParameters: {"tz_offset": _tzOffset, "pet_id": ?petId},
    );
    return ReminderListResponseEntity.fromJson(response);
  }

  // GET /reminders/:id
  static Future<ReminderItem?> getReminder(int id) async {
    var response = await HttpUtil().get(
      'reminders/$id',
      queryParameters: {"tz_offset": _tzOffset},
    );
    var data = response["data"];
    return data == null ? null : ReminderItem.fromJson(data);
  }

  // GET /reminders/occurrences -> every occurrence between two days (both included)
  static Future<OccurrenceListResponseEntity> getOccurrences({
    required DateTime from,
    required DateTime to,
    int? petId,
  }) async {
    var response = await HttpUtil().get(
      'reminders/occurrences',
      queryParameters: {
        "from": formatApiDate(from),
        "to": formatApiDate(to),
        "tz_offset": _tzOffset,
        "pet_id": ?petId,
      },
    );
    return OccurrenceListResponseEntity.fromJson(response);
  }

  // GET /reminders/history?status=completed|deleted
  // only the last 7 days , today included (7 Nov -> 1 Nov until 7 Nov)
  static Future<ReminderHistoryResponseEntity> getHistory({
    required String status,
    int? petId,
  }) async {
    var response = await HttpUtil().get(
      'reminders/history',
      queryParameters: {
        "status": status,
        "days": 7,
        "tz_offset": _tzOffset,
        "pet_id": ?petId,
      },
    );
    return ReminderHistoryResponseEntity.fromJson(response);
  }

  // POST /reminders -> one reminder per pet
  static Future<ReminderListResponseEntity> createReminder(
    ReminderItem reminder,
    List<int> petIds,
  ) async {
    var response = await HttpUtil().post(
      'reminders',
      data: {...reminder.toJson(), "pet_ids": petIds},
    );
    return ReminderListResponseEntity.fromJson(response);
  }

  // PUT /reminders/:id -> only this pet's copy changes
  static Future<void> updateReminder(ReminderItem reminder) async {
    await HttpUtil().put(
      'reminders/${reminder.id}',
      data: {...reminder.toJson(), "pet_id": reminder.pet_id},
    );
  }

  // DELETE /reminders/:id -> moves it to history "deleted"
  static Future<void> deleteReminder(int id) async {
    await HttpUtil().delete('reminders/$id');
  }

  // POST /reminders/:id/log -> reminder_logs
  // status : done , undo
  static Future<void> logOccurrence(TaskItem task, String status) async {
    await HttpUtil().post(
      'reminders/${task.reminder_id}/log',
      data: {"scheduled_for": task.logScheduledFor, "status": status},
    );
  }

  // History > Completed : hide this tick from the list (it stays done)
  static Future<void> hideHistoryEntry(TaskItem task) async {
    await HttpUtil().delete(
      'reminders/${task.reminder_id}/history',
      queryParameters: {"scheduled_for": task.logScheduledFor},
    );
  }

  // History > Deleted : remove the reminder for good
  static Future<void> deleteReminderForever(int id) async {
    await HttpUtil().delete('reminders/$id/permanent');
  }
}

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/pages/home/provider/home_state.dart';
import 'package:smart_pet_care/pages/home/repo/home_repo.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
part 'home_notifier.g.dart';

@riverpod
class HomeNotifier extends _$HomeNotifier {
  // switching pets fast , only the latest request may update the tasks / reminders
  int _taskRequestId = 0;
  int _reminderRequestId = 0;

  @override
  HomeState build() {
    return HomeState();
  }

  // pets first , then the tasks of the selected pet
  Future<void> loadAll() async {
    state = state.copyWith(isLoading: state.pets.isEmpty);
    // the badges don't depend on the pets , load them at the same time
    loadUnreadCounts();
    try {
      final result = await HomeRepo.getPets();
      if (!ref.mounted) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }

      List<PetItem> pets = result.data!;
      if (pets.isEmpty) {
        state = HomeState(
          isLoading: false,
          unreadMessages: state.unreadMessages,
          unreadNotifications: state.unreadNotifications,
        );
        return;
      }

      // keep the selected pet after a refresh if it still exists
      int selectedId = pets.any((pet) => pet.id == state.selectedPetId)
          ? state.selectedPetId!
          : pets.first.id!;
      state = state.copyWith(pets: pets, selectedPetId: selectedId);
      await loadTasks();
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Load home failed: $e");
      }
      state = state.copyWith(isLoading: false, errorMsg: _errorMessage(e));
    }
  }

  // today's tasks + the pet's reminders , at the same time
  Future<void> loadTasks() async {
    await Future.wait([_loadTodayTasks(), loadReminders()]);
  }

  Future<void> _loadTodayTasks() async {
    int requestId = ++_taskRequestId;
    state = state.copyWith(isTasksLoading: true, errorMsg: state.errorMsg);
    try {
      final result = await HomeRepo.getTodayTasks(petId: state.selectedPetId);
      if (!ref.mounted || requestId != _taskRequestId) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }
      state = state.copyWith(
        isLoading: false,
        isTasksLoading: false,
        // like iOS Reminders : done / skipped tasks don't come back after a refresh
        // (ticking one now only strikes it through , see toggleTask)
        tasks: result.data!.tasks.where((t) => !t.isClosed).toList(),
        appointments: result.data!.upcoming_appointments,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _taskRequestId) return;
      if (kDebugMode) {
        print("Load tasks failed: $e");
      }
      state = state.copyWith(
        isLoading: false,
        isTasksLoading: false,
        tasks: [],
        appointments: [],
        errorMsg: _errorMessage(e),
      );
    }
  }

  // a failure only empties the section , today's tasks show the error
  Future<void> loadReminders() async {
    int requestId = ++_reminderRequestId;
    state = state.copyWith(isRemindersLoading: true, errorMsg: state.errorMsg);
    try {
      final result = await HomeRepo.getReminders(petId: state.selectedPetId);
      if (!ref.mounted || requestId != _reminderRequestId) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }
      state = state.copyWith(
        isRemindersLoading: false,
        // like today's tasks : a reminder with nothing left to do (all done / ended)
        // is not shown after a refresh
        reminders: result.data!.where((r) => r.next_due_at != null).toList(),
        errorMsg: state.errorMsg,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _reminderRequestId) return;
      if (kDebugMode) {
        print("Load reminders failed: $e");
      }
      state = state.copyWith(
        isRemindersLoading: false,
        reminders: [],
        errorMsg: state.errorMsg,
      );
    }
  }

  // unread chat messages + notifications for the header badges
  // a failure only hides the badges , so it never shows an error
  Future<void> loadUnreadCounts() async {
    try {
      final counts = await HomeRepo.getUnreadCounts();
      if (!ref.mounted) return;
      state = state.copyWith(
        errorMsg: state.errorMsg,
        unreadMessages: counts.messages,
        unreadNotifications: counts.notifications,
      );
    } catch (e) {
      if (kDebugMode) {
        print("Load unread counts failed: $e");
      }
    }
  }

  Future<void> selectPet(int petId) async {
    if (petId == state.selectedPetId) return;
    state = state.copyWith(
      selectedPetId: petId,
      tasks: [],
      appointments: [],
      reminders: [],
    );
    await loadTasks();
  }

  // update the tick right away , put it back if the server fails
  // returns false when it failed so the page can show a toast
  Future<bool> toggleTask(TaskItem task) async {
    bool done = !task.done;
    DateTime? due = task.dueAtLocal;
    bool overdue = !done && due != null && due.isBefore(DateTime.now());
    // ticking a skipped task makes it done
    _replaceTask(task.copyWith(done: done, skipped: false, overdue: overdue));

    try {
      if (done) {
        await HomeRepo.completeTask(task);
      } else {
        await HomeRepo.uncompleteTask(task);
      }
      return true;
    } catch (e) {
      if (kDebugMode) {
        print("Toggle task failed: $e");
      }
      if (ref.mounted) _replaceTask(task);
      return false;
    }
  }

  void _replaceTask(TaskItem task) {
    state = state.copyWith(
      errorMsg: state.errorMsg,
      tasks: state.tasks.map((t) => t.id == task.id ? task : t).toList(),
    );
  }

  String _errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? tr.somethingWentWrong;
    }
    return tr.cannotConnect;
  }
}

import 'package:smart_pet_care/common/models/entities.dart';

class HomeState {
  // first load of pets + tasks (full screen spinner)
  final bool isLoading;
  // switching pet (spinner only in the task section)
  final bool isTasksLoading;
  final String? errorMsg;
  final List<PetItem> pets;
  final int? selectedPetId;
  final List<TaskItem> tasks;
  final List<TaskItem> appointments;
  // badges on the chat & notification icons
  final int unreadMessages;
  final int unreadNotifications;

  HomeState({
    this.isLoading = true,
    this.isTasksLoading = false,
    this.errorMsg,
    this.pets = const [],
    this.selectedPetId,
    this.tasks = const [],
    this.appointments = const [],
    this.unreadMessages = 0,
    this.unreadNotifications = 0,
  });

  PetItem? get selectedPet {
    for (var pet in pets) {
      if (pet.id == selectedPetId) return pet;
    }
    return null;
  }

  // errorMsg is always replaced , pass it again to keep it
  HomeState copyWith({
    bool? isLoading,
    bool? isTasksLoading,
    String? errorMsg,
    List<PetItem>? pets,
    int? selectedPetId,
    List<TaskItem>? tasks,
    List<TaskItem>? appointments,
    int? unreadMessages,
    int? unreadNotifications,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      isTasksLoading: isTasksLoading ?? this.isTasksLoading,
      errorMsg: errorMsg,
      pets: pets ?? this.pets,
      selectedPetId: selectedPetId ?? this.selectedPetId,
      tasks: tasks ?? this.tasks,
      appointments: appointments ?? this.appointments,
      unreadMessages: unreadMessages ?? this.unreadMessages,
      unreadNotifications: unreadNotifications ?? this.unreadNotifications,
    );
  }
}

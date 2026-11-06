import 'package:smart_pet_care/common/models/entities.dart';

class ProfileState {
  // the saved profile shows right away , GET /me refreshes it
  final UserProfile user;
  final bool isRefreshing;

  ProfileState({required this.user, this.isRefreshing = false});

  ProfileState copyWith({UserProfile? user, bool? isRefreshing}) {
    return ProfileState(
      user: user ?? this.user,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

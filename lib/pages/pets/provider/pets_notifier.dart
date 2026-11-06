import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_state.dart';
import 'package:smart_pet_care/pages/pets/repo/pets_repo.dart';
part 'pets_notifier.g.dart';

String petsErrorMessage(Object e) {
  if (e is DioException && e.response?.data is Map) {
    return e.response?.data["msg"] ?? tr.somethingWentWrong;
  }
  return tr.cannotConnect;
}

// My pets
@riverpod
class PetsNotifier extends _$PetsNotifier {
  @override
  PetsListState build() {
    return PetsListState();
  }

  Future<void> load() async {
    // keep the list on screen while refreshing
    state = PetsListState(isLoading: state.pets.isEmpty, pets: state.pets);
    try {
      final result = await PetsRepo.getPets();
      if (!ref.mounted) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }
      state = PetsListState(isLoading: false, pets: result.data!);
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Load pets failed: $e");
      }
      state = PetsListState(
        isLoading: false,
        pets: state.pets,
        errorMsg: petsErrorMessage(e),
      );
    }
  }
}

// one pet + vaccinations , petId : the route argument
@riverpod
class PetDetailNotifier extends _$PetDetailNotifier {
  @override
  PetDetailState build(int petId) {
    return PetDetailState();
  }

  Future<void> load() async {
    state = PetDetailState(
      isLoading: state.pet == null,
      pet: state.pet,
      vaccinations: state.vaccinations,
    );
    try {
      // both at the same time
      final results = await Future.wait([
        PetsRepo.getPet(petId),
        PetsRepo.getVaccinations(petId),
      ]);
      if (!ref.mounted) return;
      final pet = results[0] as PetResponseEntity;
      final vaccinations = results[1] as VaccinationListResponseEntity;
      if (pet.data == null) throw Exception(pet.msg);
      state = PetDetailState(
        isLoading: false,
        pet: pet.data,
        vaccinations: vaccinations.data ?? [],
      );
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Load pet failed: $e");
      }
      state = PetDetailState(
        isLoading: false,
        pet: state.pet,
        vaccinations: state.vaccinations,
        errorMsg: petsErrorMessage(e),
      );
    }
  }
}

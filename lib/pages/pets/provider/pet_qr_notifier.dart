import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_notifier.dart';
import 'package:smart_pet_care/pages/pets/repo/pets_repo.dart';
part 'pet_qr_notifier.g.dart';

class PetQrState {
  final bool isLoading;
  final String? errorMsg;
  final List<PetItem> pets;
  final int? selectedPetId;
  final bool isSaving;

  PetQrState({
    this.isLoading = true,
    this.errorMsg,
    this.pets = const [],
    this.selectedPetId,
    this.isSaving = false,
  });

  PetItem? get selectedPet {
    for (var pet in pets) {
      if (pet.id == selectedPetId) return pet;
    }
    return null;
  }

  PetQrState copyWith({
    bool? isLoading,
    String? errorMsg,
    List<PetItem>? pets,
    int? selectedPetId,
    bool? isSaving,
  }) {
    return PetQrState(
      isLoading: isLoading ?? this.isLoading,
      errorMsg: errorMsg,
      pets: pets ?? this.pets,
      selectedPetId: selectedPetId ?? this.selectedPetId,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

// the QR tag page : pick a pet , its QR , lost mode , show contact
@riverpod
class PetQrNotifier extends _$PetQrNotifier {
  @override
  PetQrState build() {
    return PetQrState();
  }

  // petId : open on this pet (from the pet page) , else the first one
  Future<void> init({int? petId}) async {
    try {
      final result = await PetsRepo.getPets();
      if (!ref.mounted) return;
      List<PetItem> pets = result.data ?? [];
      int? selected = pets.any((p) => p.id == petId)
          ? petId
          : pets.isEmpty
          ? null
          : pets.first.id;
      state = PetQrState(isLoading: false, pets: pets, selectedPetId: selected);
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Load pets failed: $e");
      }
      state = state.copyWith(isLoading: false, errorMsg: petsErrorMessage(e));
    }
  }

  void selectPet(int petId) => state = state.copyWith(selectedPetId: petId);

  // PUT /pets/:id with lost / lost_message , throws on failure
  Future<void> update(Map<String, dynamic> changes) async {
    PetItem? pet = state.selectedPet;
    if (pet == null) return;
    state = state.copyWith(isSaving: true);
    try {
      final result = await PetsRepo.updatePet(pet.id!, changes);
      if (!ref.mounted) return;
      PetItem? updated = result.data;
      if (updated == null) throw Exception(result.msg);
      state = state.copyWith(
        isSaving: false,
        pets: state.pets.map((p) => p.id == updated.id ? updated : p).toList(),
      );
    } catch (e) {
      if (ref.mounted) state = state.copyWith(isSaving: false);
      rethrow;
    }
  }
}

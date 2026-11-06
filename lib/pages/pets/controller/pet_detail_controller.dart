import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/pets/controller/pet_form_controller.dart';
import 'package:smart_pet_care/pages/pets/controller/pet_pdf.dart';
import 'package:smart_pet_care/pages/pets/controller/vaccination_form_controller.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_notifier.dart';

class PetDetailController {
  final int petId;
  bool _exporting = false;

  PetDetailController({required this.petId});

  Future<void> load(WidgetRef ref) {
    return ref.read(petDetailProvider(petId).notifier).load();
  }

  // the page below (My pets / home) reloads when this page pops true
  Future<void> edit(WidgetRef ref, PetItem pet) async {
    var result = await navKey.currentState?.pushNamed(
      AppRoutesNames.ADD_PET,
      arguments: pet,
    );
    if (result == PetFormResult.deleted) {
      navKey.currentState?.pop(true);
    } else if (result == PetFormResult.saved && ref.context.mounted) {
      await load(ref);
    }
  }

  Future<void> openVaccination(
    WidgetRef ref,
    PetItem pet, [
    VaccinationItem? vaccination,
  ]) async {
    var result = await navKey.currentState?.pushNamed(
      AppRoutesNames.VACCINATION_FORM,
      arguments: VaccinationFormArgs(petId: petId, vaccination: vaccination),
    );
    if (result == true && ref.context.mounted) await load(ref);
  }

  Future<void> openQr(WidgetRef ref) async {
    await navKey.currentState?.pushNamed(
      AppRoutesNames.PET_QR,
      arguments: petId,
    );
    // lost mode may have changed
    if (ref.context.mounted) await load(ref);
  }

  // profile + vaccinations as a PDF , the share sheet can print / save / send it
  Future<void> exportPdf(WidgetRef ref) async {
    if (_exporting) return;
    final state = ref.read(petDetailProvider(petId));
    PetItem? pet = state.pet;
    if (pet == null) return;
    _exporting = true;
    toastInfo(msg: tr.pdfPreparing);
    try {
      final bytes = await buildPetPdf(pet, state.vaccinations);
      await Printing.sharePdf(
        bytes: bytes,
        filename: "${pdfFileName(pet.name ?? "pet")}.pdf",
      );
    } catch (e) {
      if (kDebugMode) {
        print("Export pdf failed: $e");
      }
      toastInfo(msg: tr.pdfFailed);
    } finally {
      _exporting = false;
    }
  }
}

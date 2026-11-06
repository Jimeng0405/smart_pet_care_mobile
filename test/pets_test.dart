import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/pet_format.dart';
import 'package:smart_pet_care/pages/pets/controller/pet_pdf.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_state.dart';

void main() {
  // the app loads these in Global.init
  setUpAll(() => initializeDateFormatting());
  tearDown(() => AppLocale.set('en'));

  test('PetItem parses the new fields with defaults', () {
    final pet = PetItem.fromJson({
      "id": 3,
      "name": "Milo",
      "species": "dog",
      "weight_kg": 12,
      "qr_url": "http://x/public/pets/abc",
      "lost": true,
    });
    expect(pet.weight_kg, 12.0);
    expect(pet.gender, "unknown");
    expect(pet.lost, isTrue);
    expect(pet.qr_show_contact, isTrue);
    expect(PetItem.fromJson({"name": "Luna"}).lost, isFalse);
  });

  test('weightText drops trailing zeros', () {
    expect(weightText(4), "4 kg");
    expect(weightText(4.5), "4.5 kg");
    expect(weightText(12.35), "12.35 kg");
  });

  test('pet form starts from the pet', () {
    final state = PetFormState.from(
      PetItem(name: "Milo", species: "cat", weight_kg: 4.0, dob: "2024-02-29"),
    );
    expect(state.isEditing, isTrue);
    expect(state.weight, "4");
    expect(state.dob, DateTime(2024, 2, 29));
    expect(PetFormState.from(null).species, "dog");
  });

  test('vaccination reminder only for a next due date not passed', () {
    final today = DateTime.now();
    final base = VaccinationFormState(petId: 1, dateGiven: DateTime(2020));
    expect(base.canRemind, isFalse);
    expect(
      base.copyWith(nextDue: DateTime(today.year, today.month, today.day)).canRemind,
      isTrue,
    );
    expect(base.copyWith(nextDue: DateTime(2021)).canRemind, isFalse);
    expect(VaccinationItem(next_due: "2020-01-01").isDue, isTrue);
  });

  test('pdf file names are safe', () {
    expect(pdfFileName("Milo the Corgi!"), "Milo_the_Corgi");
    expect(pdfFileName("小白"), "小白");
    expect(pdfFileName("??"), "pet");
  });

  test('the PDF builds in every language (built-in font when offline)', () async {
    for (final lang in ['en', 'zh', 'ms']) {
      AppLocale.set(lang);
      final bytes = await buildPetPdf(
        PetItem(name: "Milo", species: "dog", breed: "Corgi", dob: "2023-08-14", weight_kg: 12.3),
        [VaccinationItem(vaccine: "Rabies", date_given: "2026-01-10", next_due: "2027-01-10", notes: "ok")],
      );
      expect(String.fromCharCodes(bytes.take(5)), "%PDF-");
    }
  });
}

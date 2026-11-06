import 'dart:io';

import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/services/photo_storage.dart';

class PetsRepo {
  // GET /pets -> pets table
  static Future<PetListResponseEntity> getPets() async {
    var response = await HttpUtil().get('pets');
    return PetListResponseEntity.fromJson(response);
  }

  static Future<PetResponseEntity> getPet(int id) async {
    var response = await HttpUtil().get('pets/$id');
    return PetResponseEntity.fromJson(response);
  }

  // POST /pets , body : name , species , breed , gender , dob , weight_kg , photo_url
  static Future<PetResponseEntity> createPet(Map<String, dynamic> body) async {
    var response = await HttpUtil().post('pets', data: body);
    return PetResponseEntity.fromJson(response);
  }

  // PUT /pets/:id , only the keys in changes are updated
  // exp : {"lost": true , "lost_message": "Reward RM100"}
  static Future<PetResponseEntity> updatePet(
    int id,
    Map<String, dynamic> changes,
  ) async {
    var response = await HttpUtil().put('pets/$id', data: changes);
    return PetResponseEntity.fromJson(response);
  }

  // DELETE /pets/:id -> the pet , its reminders and vaccinations
  static Future<void> deletePet(int id) async {
    await HttpUtil().delete('pets/$id');
  }

  // Firebase Storage , returns the download url for photo_url
  static Future<String> uploadPhoto(File file) {
    return PhotoStorage.upload(file, prefix: 'pet');
  }

  static Future<void> deletePhoto(String? url) => PhotoStorage.delete(url);

  // GET /pets/:id/vaccinations , newest first
  static Future<VaccinationListResponseEntity> getVaccinations(
    int petId,
  ) async {
    var response = await HttpUtil().get('pets/$petId/vaccinations');
    return VaccinationListResponseEntity.fromJson(response);
  }

  // POST (id null) or PUT /pets/:petId/vaccinations/:id
  // body : vaccine , date_given , next_due , notes , reminder ({title , start_at} or null)
  static Future<void> saveVaccination(
    int petId,
    int? id,
    Map<String, dynamic> body,
  ) async {
    if (id == null) {
      await HttpUtil().post('pets/$petId/vaccinations', data: body);
    } else {
      await HttpUtil().put('pets/$petId/vaccinations/$id', data: body);
    }
  }

  static Future<void> deleteVaccination(int petId, int id) async {
    await HttpUtil().delete('pets/$petId/vaccinations/$id');
  }
}

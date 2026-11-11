import 'dart:io';

import 'package:dio/dio.dart';
import 'package:smart_pet_care/common/services/http_util.dart';

// pet photos and profile photos are saved on our backend (like marketplace / community photos) :
// POST /uploads/pet-photo or /uploads/avatar -> 'uploads/pets/x.jpg'
// the server deletes the old file itself when PUT /pets , PUT /me or a delete replaces it
// show them with AppConstants.fileUrl(path)
class PhotoStorage {
  static Future<String> uploadPetPhoto(File file) =>
      _upload(file, 'uploads/pet-photo');

  static Future<String> uploadAvatar(File file) =>
      _upload(file, 'uploads/avatar');

  // returns the server path to save in photo_url / avatar
  static Future<String> _upload(File file, String endpoint) async {
    var form = FormData.fromMap({
      'photos': await MultipartFile.fromFile(
        file.path,
        contentType: _mediaType(file.path),
      ),
    });
    var response = await HttpUtil().post(
      endpoint,
      data: form,
      options: Options(
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    return List<String>.from(response["data"]["paths"]).first;
  }

  static DioMediaType _mediaType(String path) {
    String lower = path.toLowerCase();
    if (lower.endsWith('.png')) return DioMediaType('image', 'png');
    if (lower.endsWith('.webp')) return DioMediaType('image', 'webp');
    return DioMediaType('image', 'jpeg');
  }
}

import 'package:dio/dio.dart';
import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// the server's { code , msg , data } message , or a friendly one when it can't be reached
String communityErrorMessage(Object e) {
  if (e is DioException) {
    var data = e.response?.data;
    if (data is Map && data["msg"] is String) return data["msg"];
    if (e.response == null) {
      return tr.cannotConnectCheck;
    }
  }
  return tr.somethingWentWrongRetry;
}

bool isCommunityNotFound(Object e) =>
    e is DioException && e.response?.statusCode == 404;

// /lost-found , /adoptions and /uploads/community-photos
class CommunityRepo {
  static const int pageSize = 20;
  // the map asks for all the pins at once (the server allows up to 200)
  static const int mapSize = 200;

  // ---------------------------------------------------------------- photos

  // POST /uploads/community-photos -> the server paths , same order as [filePaths]
  static Future<List<String>> uploadPhotos(List<String> filePaths) async {
    if (filePaths.isEmpty) return [];
    var form = FormData();
    for (var path in filePaths) {
      form.files.add(
        MapEntry(
          'photos',
          await MultipartFile.fromFile(path, contentType: _mediaType(path)),
        ),
      );
    }
    var response = await HttpUtil().post(
      'uploads/community-photos',
      data: form,
      options: Options(
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    return List<String>.from(response["data"]["paths"]);
  }

  // the server only accepts jpg / png / webp , image_picker gives jpg in most cases
  static DioMediaType _mediaType(String path) {
    String lower = path.toLowerCase();
    if (lower.endsWith('.png')) return DioMediaType('image', 'png');
    if (lower.endsWith('.webp')) return DioMediaType('image', 'webp');
    return DioMediaType('image', 'jpeg');
  }

  // ---------------------------------------------------------- lost & found

  // GET /lost-found , active posts only , me = my location (distance + filter)
  static Future<CommunityPage<LostPost>> browseLost(
    LostFilter filter, {
    LatLng? me,
    int page = 1,
    int limit = pageSize,
  }) async {
    var response = await HttpUtil().get(
      'lost-found',
      queryParameters: filter.toQuery(me: me, page: page, limit: limit),
    );
    return CommunityPage.fromJson(response["data"], LostPost.fromJson);
  }

  // GET /lost-found/mine
  static Future<List<LostPost>> myLostPosts() async {
    var response = await HttpUtil().get('lost-found/mine');
    return _list(response, LostPost.fromJson);
  }

  // GET /lost-found/:id
  static Future<LostPost> lostPost(int id) async {
    var response = await HttpUtil().get('lost-found/$id');
    return LostPost.fromJson(response["data"]);
  }

  // POST /lost-found
  static Future<LostPost> createLost(LostPostInput input) async {
    var response = await HttpUtil().post('lost-found', data: input.toJson());
    return LostPost.fromJson(response["data"]);
  }

  // PUT /lost-found/:id
  static Future<LostPost> updateLost(int id, LostPostInput input) async {
    var response = await HttpUtil().put('lost-found/$id', data: input.toJson());
    return LostPost.fromJson(response["data"]);
  }

  // DELETE /lost-found/:id
  static Future<void> deleteLost(int id) async {
    await HttpUtil().delete('lost-found/$id');
  }

  // POST /lost-found/:id/reunited
  static Future<LostPost> markReunited(int id) async {
    var response = await HttpUtil().post('lost-found/$id/reunited');
    return LostPost.fromJson(response["data"]);
  }

  // -------------------------------------------------------------- adoption

  // GET /adoptions , available animals only
  static Future<CommunityPage<AdoptionAnimal>> browseAdoptions(
    AdoptionFilter filter, {
    LatLng? me,
    int page = 1,
  }) async {
    var response = await HttpUtil().get(
      'adoptions',
      queryParameters: filter.toQuery(me: me, page: page, limit: pageSize),
    );
    return CommunityPage.fromJson(response["data"], AdoptionAnimal.fromJson);
  }

  // GET /adoptions/mine
  static Future<List<AdoptionAnimal>> myAdoptions() async {
    var response = await HttpUtil().get('adoptions/mine');
    return _list(response, AdoptionAnimal.fromJson);
  }

  // GET /adoptions/:id
  static Future<AdoptionAnimal> adoption(int id) async {
    var response = await HttpUtil().get('adoptions/$id');
    return AdoptionAnimal.fromJson(response["data"]);
  }

  // POST /adoptions
  static Future<AdoptionAnimal> createAdoption(AdoptionInput input) async {
    var response = await HttpUtil().post('adoptions', data: input.toJson());
    return AdoptionAnimal.fromJson(response["data"]);
  }

  // PUT /adoptions/:id
  static Future<AdoptionAnimal> updateAdoption(
    int id,
    AdoptionInput input,
  ) async {
    var response = await HttpUtil().put('adoptions/$id', data: input.toJson());
    return AdoptionAnimal.fromJson(response["data"]);
  }

  // DELETE /adoptions/:id
  static Future<void> deleteAdoption(int id) async {
    await HttpUtil().delete('adoptions/$id');
  }

  // POST /adoptions/:id/apply , then the app opens the chat
  static Future<AdoptionAnimal> apply(int id) async {
    var response = await HttpUtil().post('adoptions/$id/apply');
    return AdoptionAnimal.fromJson(response["data"]);
  }

  // GET /adoptions/:id/applications , the poster only
  static Future<List<AdoptionApplication>> applications(int id) async {
    var response = await HttpUtil().get('adoptions/$id/applications');
    return _list(response, AdoptionApplication.fromJson);
  }

  // POST /adoptions/:id/adopted , adopterUid = one of the applicants , null = someone else
  static Future<AdoptionAnimal> markAdopted(
    int id, {
    String? adopterUid,
  }) async {
    var response = await HttpUtil().post(
      'adoptions/$id/adopted',
      data: {"adopter_uid": ?adopterUid},
    );
    return AdoptionAnimal.fromJson(response["data"]);
  }

  static List<T> _list<T>(
    dynamic response,
    T Function(Map<String, dynamic>) item,
  ) {
    return (response["data"] as List)
        .map((x) => item(Map<String, dynamic>.from(x)))
        .toList();
  }
}

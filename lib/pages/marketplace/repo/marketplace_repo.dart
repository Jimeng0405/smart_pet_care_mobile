import 'package:dio/dio.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// the server's { code , msg , data } message , or a friendly one when it can't be reached
String marketErrorMessage(Object e) {
  if (e is DioException) {
    var data = e.response?.data;
    if (data is Map && data["msg"] is String) return data["msg"];
    if (e.response == null) {
      return tr.cannotConnectCheck;
    }
  }
  return tr.somethingWentWrongRetry;
}

bool isNotFound(Object e) => e is DioException && e.response?.statusCode == 404;

bool isConflict(Object e) => e is DioException && e.response?.statusCode == 409;

class MarketplaceRepo {
  static const int pageSize = 20;

  // GET /listings/categories
  static Future<List<ListingCategory>> getCategories() async {
    var response = await HttpUtil().get('listings/categories');
    return List<ListingCategory>.from(
      (response["data"] as List).map((x) => ListingCategory.fromJson(x)),
    );
  }

  // GET /listings?... , active listings only
  static Future<ListingPage> browse(
    ListingFilter filter, {
    int page = 1,
  }) async {
    var response = await HttpUtil().get(
      'listings',
      queryParameters: filter.toQuery(page: page, limit: pageSize),
    );
    return ListingPage.fromJson(response["data"]);
  }

  // GET /listings/mine , active + sold
  static Future<List<ListingCard>> mine() async {
    var response = await HttpUtil().get('listings/mine');
    return _cards(response);
  }

  // GET /listings/favourites , the wishlist
  static Future<List<ListingCard>> favourites() async {
    var response = await HttpUtil().get('listings/favourites');
    return _cards(response);
  }

  // GET /listings/:id
  static Future<ListingDetail> detail(int id) async {
    var response = await HttpUtil().get('listings/$id');
    return ListingDetail.fromJson(response["data"]);
  }

  // POST /uploads/listing-photos -> the server paths , same order as [filePaths]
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
      'uploads/listing-photos',
      data: form,
      // several photos on a slow wifi
      options: Options(
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    return List<String>.from(response["data"]["paths"]);
  }

  // POST /listings
  static Future<ListingDetail> create(ListingInput input) async {
    var response = await HttpUtil().post('listings', data: input.toJson());
    return ListingDetail.fromJson(response["data"]);
  }

  // PUT /listings/:id
  static Future<ListingDetail> update(int id, ListingInput input) async {
    var response = await HttpUtil().put('listings/$id', data: input.toJson());
    return ListingDetail.fromJson(response["data"]);
  }

  // DELETE /listings/:id
  static Future<void> delete(int id) async {
    await HttpUtil().delete('listings/$id');
  }

  // POST /listings/:id/sold , buyerUid = the chat buyer it went to , null = someone else
  static Future<ListingDetail> markSold(int id, {String? buyerUid}) async {
    var response = await HttpUtil().post(
      'listings/$id/sold',
      data: {"buyer_uid": ?buyerUid},
    );
    return ListingDetail.fromJson(response["data"]);
  }

  // POST / DELETE /listings/:id/favourite
  static Future<void> setFavourite(int id, bool favourite) async {
    if (favourite) {
      await HttpUtil().post('listings/$id/favourite');
    } else {
      await HttpUtil().delete('listings/$id/favourite');
    }
  }

  // POST /listings/:id/rating
  static Future<ListingDetail> rateSeller(
    int id, {
    required int stars,
    String? comment,
  }) async {
    var response = await HttpUtil().post(
      'listings/$id/rating',
      data: {"stars": stars, "comment": ?comment},
    );
    return ListingDetail.fromJson(response["data"]);
  }

  static List<ListingCard> _cards(dynamic response) {
    return List<ListingCard>.from(
      (response["data"] as List).map((x) => ListingCard.fromJson(x)),
    );
  }

  // the server only accepts jpg / png / webp , image_picker gives jpg in most cases
  static DioMediaType _mediaType(String path) {
    String lower = path.toLowerCase();
    if (lower.endsWith('.png')) return DioMediaType('image', 'png');
    if (lower.endsWith('.webp')) return DioMediaType('image', 'webp');
    return DioMediaType('image', 'jpeg');
  }
}

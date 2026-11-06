import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

int get _tzOffset => DateTime.now().timeZoneOffset.inMinutes;

class BookingsRepo {
  // GET /pets -> "which pets" on the booking forms
  static Future<PetListResponseEntity> getPets() async {
    var response = await HttpUtil().get('pets');
    return PetListResponseEntity.fromJson(response);
  }

  // GET /bookings -> my bookings as an owner
  static Future<BookingListResponseEntity> getBookings() async {
    var response = await HttpUtil().get('bookings');
    return BookingListResponseEntity.fromJson(response);
  }

  // GET /bookings/:id -> detail + timeline
  static Future<BookingResponseEntity> getBooking(int id) async {
    var response = await HttpUtil().get('bookings/$id');
    return BookingResponseEntity.fromJson(response);
  }

  // POST /bookings -> vet / hotel saved , sitter request sent
  static Future<BookingResponseEntity> createBooking(
    Map<String, dynamic> body,
  ) async {
    var response = await HttpUtil().post(
      'bookings',
      data: {...body, "tz_offset": _tzOffset},
    );
    return BookingResponseEntity.fromJson(response);
  }

  // POST /bookings/:id/cancel
  static Future<BookingResponseEntity> cancelBooking(
    int id, {
    String? reason,
  }) async {
    var response = await HttpUtil().post(
      'bookings/$id/cancel',
      data: {"reason": reason},
    );
    return BookingResponseEntity.fromJson(response);
  }

  // POST /bookings/:id/accept|reject|start|complete (sitter)
  static Future<BookingResponseEntity> sitterAction(
    int id,
    String action, {
    String? note,
  }) async {
    var response = await HttpUtil().post(
      'bookings/$id/$action',
      data: {"note": note},
    );
    return BookingResponseEntity.fromJson(response);
  }

  // POST /reviews
  static Future<BookingResponseEntity> review(
    int bookingId,
    int rating,
    String? comment,
  ) async {
    var response = await HttpUtil().post(
      'reviews',
      data: {"booking_id": bookingId, "rating": rating, "comment": comment},
    );
    return BookingResponseEntity.fromJson(response);
  }

  // POST /bookings/:id/chat -> makes sure the Firestore room exists , returns the other name
  static Future<String?> openChat(int bookingId) async {
    var response = await HttpUtil().post('bookings/$bookingId/chat');
    return response["data"]?["other_name"];
  }

  // POST /bookings/:id/chat/notify -> push the message to the other side
  static Future<void> notifyChat(int bookingId, String text) async {
    await HttpUtil().post(
      'bookings/$bookingId/chat/notify',
      data: {"text": text},
    );
  }

  // GET /sitters
  static Future<SitterListResponseEntity> getSitters({
    double? lat,
    double? lng,
    String? q,
    String? service,
    String? animal,
    double? maxPrice,
    double? minRating,
    DateTime? date,
  }) async {
    var response = await HttpUtil().get(
      'sitters',
      queryParameters: {
        "lat": ?lat,
        "lng": ?lng,
        if (q != null && q.trim().isNotEmpty) "q": q.trim(),
        "service": ?service,
        "animal": ?animal,
        "max_price": ?maxPrice,
        "min_rating": ?minRating,
        if (date != null) "date": formatApiDate(date),
      },
    );
    return SitterListResponseEntity.fromJson(response);
  }

  // GET /sitters/:id -> profile , services , reviews , unavailable days
  static Future<SitterItem?> getSitter(
    int id, {
    double? lat,
    double? lng,
  }) async {
    var response = await HttpUtil().get(
      'sitters/$id',
      queryParameters: {"lat": ?lat, "lng": ?lng},
    );
    var data = response["data"];
    return data == null ? null : SitterItem.fromJson(data);
  }

  // GET /sitter/me -> null when I am not a sitter
  static Future<SitterItem?> getMySitterProfile() async {
    var response = await HttpUtil().get('sitter/me');
    var data = response["data"];
    return data == null ? null : SitterItem.fromJson(data);
  }

  // GET /sitter/requests -> bookings made with me as the sitter
  static Future<BookingListResponseEntity> getSitterRequests() async {
    var response = await HttpUtil().get('sitter/requests');
    return BookingListResponseEntity.fromJson(response);
  }

  // PUT /sitter/availability -> my unavailable days
  static Future<List<String>> saveAvailability(List<DateTime> dates) async {
    var response = await HttpUtil().put(
      'sitter/availability',
      data: {"dates": dates.map(formatApiDate).toList()},
    );
    return List<String>.from(response["data"] ?? []);
  }
}

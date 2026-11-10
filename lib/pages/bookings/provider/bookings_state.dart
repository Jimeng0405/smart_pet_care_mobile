import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';

class BookingsState {
  final bool isLoading;
  final String? errorMsg;
  final List<BookingItem> bookings;
  // upcoming , pending , completed , cancelled
  final String tab;
  // vet , sitter , hotel , null = all
  final String? type;
  // my sitter profile , null when I am not a sitter
  final SitterItem? sitterProfile;
  // requests waiting for me to accept (sitter mode)
  final int pendingRequests;

  BookingsState({
    this.isLoading = true,
    this.errorMsg,
    this.bookings = const [],
    this.tab = "upcoming",
    this.type,
    this.sitterProfile,
    this.pendingRequests = 0,
  });

  // also after the subscription ended : accepted bookings still have to be finished
  bool get isSitter => sitterProfile?.hasSubscribed ?? false;

  bool _matchesType(BookingItem b) => type == null || b.type == type;

  int count(String tab) => bookings
      .where((b) => _matchesType(b) && bookingTab(b.status) == tab)
      .length;

  // upcoming / pending : soonest first , completed / cancelled : newest first
  List<BookingItem> get visible {
    var list = bookings
        .where((b) => _matchesType(b) && bookingTab(b.status) == tab)
        .toList();
    bool soonestFirst = tab == "upcoming" || tab == "pending";
    list.sort((a, b) {
      int compare = (a.start_at ?? "").compareTo(b.start_at ?? "");
      return soonestFirst ? compare : -compare;
    });
    return list;
  }

  // errorMsg is always replaced , pass it again to keep it
  // type can't be put back to null with ?? , so allTypes clears it
  BookingsState copyWith({
    bool? isLoading,
    String? errorMsg,
    List<BookingItem>? bookings,
    String? tab,
    String? type,
    bool allTypes = false,
    SitterItem? sitterProfile,
    int? pendingRequests,
  }) {
    return BookingsState(
      isLoading: isLoading ?? this.isLoading,
      errorMsg: errorMsg,
      bookings: bookings ?? this.bookings,
      tab: tab ?? this.tab,
      type: allTypes ? null : type ?? this.type,
      sitterProfile: sitterProfile ?? this.sitterProfile,
      pendingRequests: pendingRequests ?? this.pendingRequests,
    );
  }
}

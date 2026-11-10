import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/main.dart';

// Shared marketplace links open the listing in the app :
//   http://<server>/l/5  (the share page) -> smartpetcare://listing/5 -> listing detail
// A link that arrives before sign in waits until the main app (Application) is shown.
class DeepLinks {
  static StreamSubscription<Uri>? _sub;
  static int? _pendingListingId;
  // Application is on screen (signed in)
  static bool _ready = false;
  static final _sitterPaymentReturns = StreamController<void>.broadcast();

  // the sitter page listens to close the Stripe page and check the result
  static Stream<void> get sitterPaymentReturns => _sitterPaymentReturns.stream;

  // once , in main() , also delivers the link that started the app
  static void init() {
    _sub ??= AppLinks().uriLinkStream.listen(
      _onLink,
      onError: (e) => debugPrint("deep link failed: $e"),
    );
  }

  // Application calls these from initState / dispose
  static void attach() {
    _ready = true;
    _flush();
  }

  static void detach() => _ready = false;

  // smartpetcare://listing/5 , or a future https://<domain>/l/5 app link
  @visibleForTesting
  static int? listingIdFrom(Uri uri) {
    if (uri.scheme == 'smartpetcare' && uri.host == 'listing') {
      return uri.pathSegments.isEmpty
          ? null
          : int.tryParse(uri.pathSegments.first);
    }
    var s = uri.pathSegments;
    if ((uri.scheme == 'http' || uri.scheme == 'https') &&
        s.length == 2 &&
        s[0] == 'l') {
      return int.tryParse(s[1]);
    }
    return null;
  }

  // the Stripe page finished : smartpetcare://sitter-subscription
  @visibleForTesting
  static bool isSitterPaymentReturn(Uri uri) =>
      uri.scheme == 'smartpetcare' && uri.host == 'sitter-subscription';

  static void _onLink(Uri uri) {
    if (isSitterPaymentReturn(uri)) {
      _sitterPaymentReturns.add(null);
      return;
    }
    int? id = listingIdFrom(uri);
    if (id == null) return;
    _pendingListingId = id;
    _flush();
  }

  static void _flush() {
    int? id = _pendingListingId;
    if (id == null || !_ready) return;
    var nav = navKey.currentState;
    if (nav == null) return;
    _pendingListingId = null;
    nav.pushNamed(AppRoutesNames.MARKET_LISTING, arguments: id);
  }
}

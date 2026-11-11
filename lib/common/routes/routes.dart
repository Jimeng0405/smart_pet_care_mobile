import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/app_status/app_status.dart';
import 'package:smart_pet_care/common/app_status/app_status_gates.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/pages/application/view/application.dart';
import 'package:smart_pet_care/pages/chatbot/view/chatbot.dart';
import 'package:smart_pet_care/pages/bookings/view/booking_detail.dart';
import 'package:smart_pet_care/pages/bookings/view/places_page.dart';
import 'package:smart_pet_care/pages/bookings/view/save_visit.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_application.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_booking_form.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_list.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_profile.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_requests.dart';
import 'package:smart_pet_care/pages/expenses/view/expense_form.dart';
import 'package:smart_pet_care/pages/expenses/view/expenses.dart';
import 'package:smart_pet_care/pages/community/view/adoption_detail.dart';
import 'package:smart_pet_care/pages/community/view/adoption_form.dart';
import 'package:smart_pet_care/pages/community/view/lost_post_detail.dart';
import 'package:smart_pet_care/pages/community/view/lost_post_form.dart';
import 'package:smart_pet_care/pages/community/view/my_community_posts.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/marketplace/view/listing_detail.dart';
import 'package:smart_pet_care/pages/marketplace/view/listing_form.dart';
import 'package:smart_pet_care/pages/marketplace/view/marketplace_search.dart';
import 'package:smart_pet_care/pages/marketplace/view/my_listings.dart';
import 'package:smart_pet_care/pages/marketplace/view/wishlist.dart';
import 'package:smart_pet_care/pages/messages/view/chat_room.dart';
import 'package:smart_pet_care/pages/messages/view/messages.dart';
import 'package:smart_pet_care/pages/notifications/view/notifications.dart';
import 'package:smart_pet_care/pages/pets/view/my_pets.dart';
import 'package:smart_pet_care/pages/pets/view/pet_detail.dart';
import 'package:smart_pet_care/pages/pets/view/pet_form.dart';
import 'package:smart_pet_care/pages/pets/view/pet_qr.dart';
import 'package:smart_pet_care/pages/pets/view/vaccination_form.dart';
import 'package:smart_pet_care/pages/phone_sign_in/view/phone_sign_in.dart';
import 'package:smart_pet_care/pages/profile/view/edit_profile.dart';
import 'package:smart_pet_care/pages/register/view/register.dart';
import 'package:smart_pet_care/pages/reminders/view/reminder_form.dart';
import 'package:smart_pet_care/pages/reminders/view/reminder_history.dart';
import 'package:smart_pet_care/pages/reminders/view/reminders.dart';
import 'package:smart_pet_care/pages/settings/view/change_password.dart';
import 'package:smart_pet_care/pages/settings/view/settings.dart';
import 'package:smart_pet_care/pages/sign_in/view/sign_in.dart';
import 'package:smart_pet_care/pages/welcome/view/welcome.dart';

class AppPages {
  static List<RouteEntity> routes() {
    return [
      RouteEntity(path: AppRoutesNames.WELCOME, page: Welcome()),
      RouteEntity(path: AppRoutesNames.SIGN_IN, page: SignIn()),
      RouteEntity(path: AppRoutesNames.REGISTER, page: Register()),
      RouteEntity(path: AppRoutesNames.PHONE_SIGN_IN, page: PhoneSignIn()),
      RouteEntity(path: AppRoutesNames.APPLICATION, page: Application()),
      RouteEntity(path: AppRoutesNames.ADD_PET, page: PetForm()),
      RouteEntity(path: AppRoutesNames.MY_PETS, page: MyPets()),
      RouteEntity(path: AppRoutesNames.PET_DETAIL, page: PetDetail()),
      RouteEntity(
        path: AppRoutesNames.VACCINATION_FORM,
        page: VaccinationForm(),
      ),
      RouteEntity(path: AppRoutesNames.PET_QR, page: PetQr()),
      // TODO : replace with the real pages
      RouteEntity(path: AppRoutesNames.ADD_REMINDER, page: ReminderForm()),
      RouteEntity(path: AppRoutesNames.REMINDERS, page: Reminders()),
      RouteEntity(
        path: AppRoutesNames.REMINDER_HISTORY,
        page: ReminderHistory(),
      ),
      RouteEntity(path: AppRoutesNames.CHAT, page: MessagesPage()),
      RouteEntity(path: AppRoutesNames.CHAT_ROOM, page: ChatRoomPage()),
      RouteEntity(
        path: AppRoutesNames.CHAT_HISTORY,
        page: ChatHistory(),
        feature: AppFeature.petbot,
      ),
      RouteEntity(
        path: AppRoutesNames.BOOKING_DETAIL,
        page: BookingDetail(),
        feature: AppFeature.bookings,
      ),
      RouteEntity(
        path: AppRoutesNames.PLACES,
        page: PlacesPage(),
        feature: AppFeature.bookings,
      ),
      RouteEntity(
        path: AppRoutesNames.SAVE_VISIT,
        page: SaveVisit(),
        feature: AppFeature.bookings,
      ),
      RouteEntity(
        path: AppRoutesNames.SITTERS,
        page: SitterList(),
        feature: AppFeature.bookings,
      ),
      RouteEntity(
        path: AppRoutesNames.SITTER_PROFILE,
        page: SitterProfile(),
        feature: AppFeature.bookings,
      ),
      RouteEntity(
        path: AppRoutesNames.SITTER_BOOKING,
        page: SitterBookingForm(),
        feature: AppFeature.bookings,
      ),
      RouteEntity(
        path: AppRoutesNames.SITTER_REQUESTS,
        page: SitterRequests(),
        feature: AppFeature.bookings,
      ),
      RouteEntity(
        path: AppRoutesNames.NOTIFICATIONS,
        page: NotificationsPage(),
      ),
      // Marketplace
      RouteEntity(
        path: AppRoutesNames.MARKET_LISTING,
        page: ListingDetailPage(),
        feature: AppFeature.marketplace,
      ),
      RouteEntity(
        path: AppRoutesNames.MARKET_FORM,
        page: ListingFormPage(),
        feature: AppFeature.marketplace,
      ),
      RouteEntity(
        path: AppRoutesNames.MARKET_MY_LISTINGS,
        page: MyListingsPage(),
        feature: AppFeature.marketplace,
      ),
      RouteEntity(
        path: AppRoutesNames.MARKET_WISHLIST,
        page: WishlistPage(),
        feature: AppFeature.marketplace,
      ),
      RouteEntity(
        path: AppRoutesNames.MARKET_SEARCH,
        page: MarketplaceSearchPage(),
        feature: AppFeature.marketplace,
      ),
      // Community
      RouteEntity(
        path: AppRoutesNames.LOST_POST,
        page: LostPostDetailPage(),
        feature: AppFeature.lostFound,
      ),
      RouteEntity(
        path: AppRoutesNames.LOST_FORM,
        page: LostPostFormPage(),
        feature: AppFeature.lostFound,
      ),
      RouteEntity(
        path: AppRoutesNames.ADOPTION_DETAIL,
        page: AdoptionDetailPage(),
        feature: AppFeature.adoption,
      ),
      RouteEntity(
        path: AppRoutesNames.ADOPTION_FORM,
        page: AdoptionFormPage(),
        feature: AppFeature.adoption,
      ),
      RouteEntity(
        path: AppRoutesNames.MY_COMMUNITY_POSTS,
        page: MyCommunityPostsPage(),
      ),
      // profile tab
      RouteEntity(path: AppRoutesNames.EDIT_PROFILE, page: EditProfile()),
      RouteEntity(path: AppRoutesNames.SETTINGS, page: Settings()),
      RouteEntity(path: AppRoutesNames.CHANGE_PASSWORD, page: ChangePassword()),
      RouteEntity(
        path: AppRoutesNames.SITTER_APPLICATION,
        page: SitterApplication(),
        feature: AppFeature.bookings,
      ),
      RouteEntity(
        path: AppRoutesNames.EXPENSES,
        page: Expenses(),
        feature: AppFeature.expenses,
      ),
      RouteEntity(
        path: AppRoutesNames.EXPENSE_FORM,
        page: ExpenseForm(),
        feature: AppFeature.expenses,
      ),
    ];
  }

  static MaterialPageRoute generateRouteSettings(RouteSettings settings) {
    if (settings.name != null) {
      // .where() is used to find items that match a condition in a list.
      // where() returns an Iterable, which can contain multiple items.
      var result = routes().where((element) {
        return element.path == settings.name;
      });

      if (result.isNotEmpty) {
        bool deviceFirstTime = Global.storageService.getDeviceOpenFirst();

        if (result.first.path == AppRoutesNames.WELCOME && deviceFirstTime) {
          // need both : the server profile we saved , and a live firebase session
          // (firebase drops the session when the password is reset or the account is disabled)
          bool hasProfile = Global.storageService.isLoggedIn();
          bool hasFirebaseSession = FirebaseAuth.instance.currentUser != null;
          if (hasProfile && hasFirebaseSession) {
            return MaterialPageRoute(
              builder: (context) {
                return Application();
              },
              settings: settings,
            );
          } else {
            // stale profile without a session , clear it so the user logs in again
            if (hasProfile) {
              Global.storageService.remove(
                AppConstants.STORAGE_USER_PROFILE_KEY,
              );
            }
            return MaterialPageRoute(
              builder: (context) {
                return SignIn();
              },
              settings: settings,
            );
          }
        } else {
          var route = result.first;
          return MaterialPageRoute(
            builder: (context) {
              // a page of a section the admin switched off -> full page notice
              if (route.feature == null) return route.page;
              return FeatureGate(feature: route.feature!, child: route.page);
            },
            settings: settings,
          );
        }
      }
    }

    return MaterialPageRoute(
      builder: (context) {
        return Welcome();
      },
      settings: settings,
    );
  }
}

class RouteEntity {
  String path;
  Widget page;
  // the section it belongs to (AppFeature) , null = always open
  String? feature;
  RouteEntity({required this.path, required this.page, this.feature});
}

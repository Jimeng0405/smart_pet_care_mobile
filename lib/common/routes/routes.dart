import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/pages/application/view/application.dart';
import 'package:smart_pet_care/pages/chatbot/view/chatbot.dart';
import 'package:smart_pet_care/pages/bookings/view/booking_chat.dart';
import 'package:smart_pet_care/pages/bookings/view/booking_detail.dart';
import 'package:smart_pet_care/pages/bookings/view/place_detail.dart';
import 'package:smart_pet_care/pages/bookings/view/places_page.dart';
import 'package:smart_pet_care/pages/bookings/view/save_visit.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_availability.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_booking_form.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_list.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_profile.dart';
import 'package:smart_pet_care/pages/bookings/view/sitter_requests.dart';
import 'package:smart_pet_care/pages/coming_soon/view/coming_soon.dart';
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
      RouteEntity(path: AppRoutesNames.CHAT_HISTORY, page: ChatHistory()),
      RouteEntity(path: AppRoutesNames.BOOKING_DETAIL, page: BookingDetail()),
      RouteEntity(path: AppRoutesNames.PLACES, page: PlacesPage()),
      RouteEntity(path: AppRoutesNames.PLACE_DETAIL, page: PlaceDetail()),
      RouteEntity(path: AppRoutesNames.SAVE_VISIT, page: SaveVisit()),
      RouteEntity(path: AppRoutesNames.SITTERS, page: SitterList()),
      RouteEntity(path: AppRoutesNames.SITTER_PROFILE, page: SitterProfile()),
      RouteEntity(
        path: AppRoutesNames.SITTER_BOOKING,
        page: SitterBookingForm(),
      ),
      RouteEntity(path: AppRoutesNames.SITTER_REQUESTS, page: SitterRequests()),
      RouteEntity(
        path: AppRoutesNames.SITTER_AVAILABILITY,
        page: SitterAvailability(),
      ),
      RouteEntity(path: AppRoutesNames.BOOKING_CHAT, page: BookingChat()),
      RouteEntity(
        path: AppRoutesNames.NOTIFICATIONS,
        page: NotificationsPage(),
      ),
      // Marketplace
      RouteEntity(
        path: AppRoutesNames.MARKET_LISTING,
        page: ListingDetailPage(),
      ),
      RouteEntity(path: AppRoutesNames.MARKET_FORM, page: ListingFormPage()),
      RouteEntity(
        path: AppRoutesNames.MARKET_MY_LISTINGS,
        page: MyListingsPage(),
      ),
      RouteEntity(path: AppRoutesNames.MARKET_WISHLIST, page: WishlistPage()),
      RouteEntity(
        path: AppRoutesNames.MARKET_SEARCH,
        page: MarketplaceSearchPage(),
      ),
      // Community
      RouteEntity(path: AppRoutesNames.LOST_POST, page: LostPostDetailPage()),
      RouteEntity(path: AppRoutesNames.LOST_FORM, page: LostPostFormPage()),
      RouteEntity(
        path: AppRoutesNames.ADOPTION_DETAIL,
        page: AdoptionDetailPage(),
      ),
      RouteEntity(path: AppRoutesNames.ADOPTION_FORM, page: AdoptionFormPage()),
      RouteEntity(
        path: AppRoutesNames.MY_COMMUNITY_POSTS,
        page: MyCommunityPostsPage(),
      ),
      // profile tab
      RouteEntity(path: AppRoutesNames.EDIT_PROFILE, page: EditProfile()),
      RouteEntity(path: AppRoutesNames.SETTINGS, page: Settings()),
      RouteEntity(path: AppRoutesNames.CHANGE_PASSWORD, page: ChangePassword()),
      // TODO : 7.5 sitter application , 7.6 expenses
      RouteEntity(
        path: AppRoutesNames.SITTER_APPLICATION,
        page: ComingSoon(
          titleOf: () => tr.becomeSitter,
          icon: Icons.volunteer_activism_outlined,
        ),
      ),
      RouteEntity(
        path: AppRoutesNames.EXPENSES,
        page: ComingSoon(
          titleOf: () => tr.expenses,
          icon: Icons.account_balance_wallet_outlined,
        ),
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
          return MaterialPageRoute(
            builder: (context) {
              return result.first.page;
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
  RouteEntity({required this.path, required this.page});
}

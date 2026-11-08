class AppRoutesNames {
  static const String WELCOME = "/";

  static const String SIGN_IN = "/SignIn";

  static const String REGISTER = "/register";

  static const String PHONE_SIGN_IN = "/phoneSignIn";

  static const String APPLICATION = "/application";

  static const String HOME = "/home";

  // add & edit pet (pass the PetItem to edit)
  static const String ADD_PET = "/addPet";

  // add & edit (pass ReminderFormArgs)
  static const String ADD_REMINDER = "/addReminder";

  // list + calendar (pass a pet id to filter)
  static const String REMINDERS = "/reminders";

  static const String REMINDER_HISTORY = "/reminderHistory";

  // Messages : every chat (from the message button on Home)
  static const String CHAT = "/chat";

  // one chat (pass the chat id : String)
  static const String CHAT_ROOM = "/chatRoom";

  // PetBot conversations , pops with the id of the one to reopen
  static const String CHAT_HISTORY = "/chatHistory";

  static const String NOTIFICATIONS = "/notifications";

  // Marketplace
  // listing detail (pass the listing id : int)
  static const String MARKET_LISTING = "/marketListing";

  // create & edit (pass a ListingDetail to edit , pops with the saved ListingDetail)
  static const String MARKET_FORM = "/marketForm";

  static const String MARKET_MY_LISTINGS = "/marketMyListings";

  static const String MARKET_WISHLIST = "/marketWishlist";

  static const String MARKET_SEARCH = "/marketSearch";

  // Community
  // lost pet post (pass the post id : int , or {"id": id , "from_chat": chatId})
  static const String LOST_POST = "/lostPost";

  // report a lost pet , edit (pass a LostPost) , pops with the saved LostPost
  static const String LOST_FORM = "/lostForm";

  // adoption listing (pass the animal id : int , or {"id": id , "from_chat": chatId})
  static const String ADOPTION_DETAIL = "/adoptionDetail";

  // post an animal for adoption , edit (pass an AdoptionAnimal) , pops with the saved AdoptionAnimal
  static const String ADOPTION_FORM = "/adoptionForm";

  // my lost posts + my adoption listings
  static const String MY_COMMUNITY_POSTS = "/myCommunityPosts";

  // profile tab
  static const String EDIT_PROFILE = "/editProfile";

  static const String SETTINGS = "/settings";

  static const String CHANGE_PASSWORD = "/changePassword";

  // pets (pass the pet id)
  static const String MY_PETS = "/myPets";

  static const String PET_DETAIL = "/petDetail";

  // add & edit vaccination record (pass VaccinationFormArgs)
  static const String VACCINATION_FORM = "/vaccinationForm";

  // the QR tag (pass a pet id , or nothing for the first pet)
  static const String PET_QR = "/petQr";

  // 7.5 - 7.6 , placeholders for now

  static const String SITTER_APPLICATION = "/sitterApplication";

  static const String EXPENSES = "/expenses";

  // Bookings
  // pass the booking id
  static const String BOOKING_DETAIL = "/bookingDetail";

  // vet clinics / pet hotels on the map , pass "vet" or "hotel"
  static const String PLACES = "/places";

  // pass PlaceArgs
  static const String PLACE_DETAIL = "/placeDetail";

  // "did you book ?" -> save the vet visit / hotel stay , pass PlaceArgs
  static const String SAVE_VISIT = "/saveVisit";

  static const String SITTERS = "/sitters";

  // pass the sitter id
  static const String SITTER_PROFILE = "/sitterProfile";

  // pass the SitterItem (with services + unavailable days)
  static const String SITTER_BOOKING = "/sitterBooking";

  // sitter mode : bookings made with me
  static const String SITTER_REQUESTS = "/sitterRequests";

  static const String SITTER_AVAILABILITY = "/sitterAvailability";

  // pass the BookingItem
  static const String BOOKING_CHAT = "/bookingChat";
}

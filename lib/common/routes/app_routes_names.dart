class AppRoutesNames {
  static const String WELCOME = "/";

  static const String SIGN_IN = "/SignIn";

  static const String REGISTER = "/register";

  static const String PHONE_SIGN_IN = "/phoneSignIn";

  static const String APPLICATION = "/application";

  static const String HOME = "/home";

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
}

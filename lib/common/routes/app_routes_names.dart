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

  static const String CHAT = "/chat";

  // PetBot conversations , pops with the id of the one to reopen
  static const String CHAT_HISTORY = "/chatHistory";

  static const String NOTIFICATIONS = "/notifications";
}

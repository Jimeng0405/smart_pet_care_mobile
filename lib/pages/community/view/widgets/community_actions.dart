import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/chat_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
import 'package:smart_pet_care/pages/community/view/location_picker.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/listing_actions.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:url_launcher/url_launcher.dart';

// actions used by the Community detail pages , My posts and the chat room

void _chatError(Object e) => toastInfo(
  msg: e.toString().contains("permission-denied")
      ? "Chat isn't set up yet (Firestore rules not published)."
      : "Couldn't start the chat. Please try again.",
);

// opens the chat page , or just goes back when we came from that same chat.
// Completes when the chat page is closed , so the caller can reload (exp : approved in the chat)
Future<void> _goToChat(
  BuildContext context,
  String chatId,
  String? fromChatId,
) async {
  if (chatId == fromChatId) {
    Navigator.of(context).pop();
    return;
  }
  await Navigator.of(context)
      .pushNamed(AppRoutesNames.CHAT_ROOM, arguments: chatId);
}

// a point in Google Maps (app or browser) , for directions
Future<void> openInMaps(LatLng point) async {
  var url = Uri.parse(
    "https://www.google.com/maps/search/?api=1&query=${point.latitude},${point.longitude}",
  );
  if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
    toastInfo(msg: "Couldn't open Maps");
  }
}

// -------------------------------------------------------------------------
// Lost & Found
// -------------------------------------------------------------------------

// "I've seen this pet" : share where it was seen (a pin on the map) and open the chat with the owner
// completes when the chat is closed
Future<void> reportSighting(
  BuildContext context,
  LostPost post, {
  String? fromChatId,
}) async {
  var owner = post.owner;
  if (owner == null) return;
  // share = pick a spot first , chat = straight to the chat
  String? choice = await showModalBottomSheet<String>(
    context: context,
    useSafeArea: true,
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (context) => Padding(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "You've seen ${post.title}?",
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 6.h),
          Text(
            "Thank you for helping! Show ${owner.name} where you saw it, then chat to share any details.",
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          SizedBox(height: 18.h),
          SizedBox(
            width: double.infinity,
            height: 48.h,
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).pop("share"),
              icon: const Icon(Icons.add_location_alt_outlined),
              label: const Text("Pin where I saw it"),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryElement,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          SizedBox(
            width: double.infinity,
            height: 48.h,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pop("chat"),
              icon: const Icon(Icons.chat_bubble_outline),
              label: Text("Chat with ${owner.name}"),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryElement,
                side: BorderSide(color: AppColors.primaryElement),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
  if (choice == null || !context.mounted) return;

  LatLng? seenAt;
  if (choice == "share") {
    seenAt = await pickLocation(
      context,
      const LocationPickerArgs(
        title: "Where did you see it?",
        hint: "Move the map to put the pin where you saw the pet",
        confirmText: "Share this spot",
      ),
    );
    // backed out of the map : no chat either
    if (seenAt == null || !context.mounted) return;
  }

  String chatId = ChatService.openPostChat(
    type: "lost",
    postId: post.id,
    title: post.title,
    photo: post.coverUrl,
    poster: owner,
    onError: _chatError,
  );
  if (seenAt != null) {
    // the chat doc was just written (on the phone) , the message follows it
    var chat = DirectChat(
      id: chatId,
      members: [owner.uid, ChatService.myUid!],
      post: ChatPost(
        type: "lost",
        id: post.id,
        title: post.title,
        posterUid: owner.uid,
        askerUid: ChatService.myUid!,
      ),
    );
    ChatService.sendSighting(chat, seenAt.latitude, seenAt.longitude);
  }
  await _goToChat(context, chatId, fromChatId);
}

// the owner : the pet is home , the post leaves the feed. chat = also thank that person.
Future<LostPost?> markLostReunited(
  BuildContext context,
  LostPost post, {
  DirectChat? chat,
}) async {
  bool ok = await confirmDialog(
    context,
    title: "Is ${post.title} home?",
    message: chat == null
        ? "The post will be marked as Reunited and removed from the feed and map."
        : "The post will be marked as Reunited and ${chat.otherName(ChatService.myUid ?? "")} will get a thank-you message.",
    confirmText: "Mark reunited",
    destructive: false,
  );
  if (!ok) return null;
  try {
    var updated = await CommunityRepo.markReunited(post.id);
    if (chat != null) ChatService.sendReunited(chat);
    toastInfo(msg: "So glad ${post.title} is home! 🎉");
    return updated;
  } catch (e) {
    toastInfo(msg: communityErrorMessage(e));
    return null;
  }
}

Future<bool> deleteLostConfirmed(BuildContext context, int postId) async {
  bool ok = await confirmDialog(
    context,
    title: "Delete post?",
    message: "This removes the post and its photos. This can't be undone.",
  );
  if (!ok) return false;
  try {
    await CommunityRepo.deleteLost(postId);
    toastInfo(msg: "Post deleted");
    return true;
  } catch (e) {
    toastInfo(msg: communityErrorMessage(e));
    return false;
  }
}

// -------------------------------------------------------------------------
// Stray Adoption
// -------------------------------------------------------------------------

// "Apply to adopt" : records the application , then opens the chat with the poster.
// Completes when the chat is closed. Returns the animal (null when cancelled / failed) ,
// the caller reloads it since things may have changed in the chat.
Future<AdoptionAnimal?> applyToAdopt(
  BuildContext context,
  AdoptionAnimal animal, {
  String? fromChatId,
}) async {
  var poster = animal.poster;
  if (poster == null) return null;
  bool alreadyApplied = animal.myApplication != null;
  AdoptionAnimal updated = animal;
  // already applied (even once it is adopted) : just go back to the chat
  if (!alreadyApplied) {
    bool ok = await confirmDialog(
      context,
      title: "Apply to adopt ${animal.name}?",
      message:
          "${poster.name} will see your application and a chat will open so you can introduce yourself and arrange a visit.",
      confirmText: "Apply",
      destructive: false,
    );
    if (!ok || !context.mounted) return null;
    try {
      updated = await CommunityRepo.apply(animal.id);
    } catch (e) {
      toastInfo(msg: communityErrorMessage(e));
      return null;
    }
    if (!context.mounted) return updated;
  }
  String chatId = ChatService.openPostChat(
    type: "adoption",
    postId: animal.id,
    title: animal.name,
    photo: animal.coverUrl,
    poster: poster,
    onError: _chatError,
  );
  if (!alreadyApplied) toastInfo(msg: "Application sent");
  await _goToChat(context, chatId, fromChatId);
  return updated;
}

// the poster picks the adopter among the applicants (or someone outside the app).
// That person gets a message in their chat. Returns the updated animal.
Future<AdoptionAnimal?> markAnimalAdopted(
  BuildContext context,
  AdoptionAnimal animal, {
  // from a chat : that person is the adopter , no picker
  DirectChat? chat,
}) async {
  String? adopterUid;
  if (chat != null) {
    String name = chat.otherName(ChatService.myUid ?? "");
    bool ok = await confirmDialog(
      context,
      title: "Approve $name?",
      message:
          "${animal.name} will be marked as Adopted by $name. Other applicants will be declined.",
      confirmText: "Approve",
      destructive: false,
    );
    if (!ok) return null;
    adopterUid = chat.otherUid(ChatService.myUid ?? "");
  } else {
    List<AdoptionApplication> applications = [];
    try {
      applications = await CommunityRepo.applications(animal.id);
    } catch (e) {
      toastInfo(msg: communityErrorMessage(e));
      return null;
    }
    if (!context.mounted) return null;
    // null = cancelled , '' = someone else , otherwise the uid
    String? picked = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: AppColors.primaryBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) =>
          _AdopterPicker(name: animal.name, applications: applications),
    );
    if (picked == null) return null;
    adopterUid = picked.isEmpty ? null : picked;
  }

  try {
    var updated = await CommunityRepo.markAdopted(
      animal.id,
      adopterUid: adopterUid,
    );
    if (chat != null) {
      ChatService.sendAdopted(chat);
    } else if (adopterUid != null) {
      // tell them in their chat , it exists when they applied from the app
      var adopterChat = await ChatService.getChat(
        DirectChat.postChatId("adoption", animal.id, adopterUid),
      );
      if (adopterChat != null) ChatService.sendAdopted(adopterChat);
    }
    toastInfo(msg: "${animal.name} has a new home! 🎉");
    return updated;
  } catch (e) {
    toastInfo(msg: communityErrorMessage(e));
    return null;
  }
}

class _AdopterPicker extends StatelessWidget {
  final String name;
  final List<AdoptionApplication> applications;
  const _AdopterPicker({required this.name, required this.applications});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 4.h),
            child: Text(
              "Who is adopting $name?",
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 8.h),
            child: Text(
              applications.isEmpty ? "No one has applied in the app yet." : "The person you pick is approved and everyone else is declined.",
              style: TextStyle(
                fontSize: 13.sp,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (var a in applications)
                  ListTile(
                    leading: userAvatar(a.applicant.avatar, a.applicant.name),
                    title: Text(
                      a.applicant.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: a.createdAt == null
                        ? null
                        : Text("Applied ${_ago(a.createdAt!)}"),
                    onTap: () => Navigator.of(context).pop(a.applicant.uid),
                  ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primarySecondaryBackground,
                    child: Icon(
                      Icons.person_off_outlined,
                      color: AppColors.primarySecondaryElementText,
                    ),
                  ),
                  title: const Text("Someone else"),
                  subtitle: const Text("Adopted outside the app"),
                  onTap: () => Navigator.of(context).pop(''),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }

  static String _ago(DateTime date) {
    var diff = DateTime.now().difference(date);
    if (diff.inHours < 1) return "just now";
    if (diff.inHours < 24) return "${diff.inHours}h ago";
    return "${diff.inDays}d ago";
  }
}

Future<bool> deleteAdoptionConfirmed(BuildContext context, int animalId) async {
  bool ok = await confirmDialog(
    context,
    title: "Delete listing?",
    message: "This removes the listing, its photos and applications. This can't be undone.",
  );
  if (!ok) return false;
  try {
    await CommunityRepo.deleteAdoption(animalId);
    toastInfo(msg: "Listing deleted");
    return true;
  } catch (e) {
    toastInfo(msg: communityErrorMessage(e));
    return false;
  }
}

// the status pill on detail pages / my posts
Widget lostStatusBadge(LostPost post) => post.isReunited
    ? communityBadge("REUNITED", color: reunitedColor, icon: Icons.home_rounded)
    : communityBadge("LOST", color: lostColor, icon: Icons.search);

Widget adoptionStatusBadge(AdoptionAnimal animal) => animal.isAdopted
    ? communityBadge("ADOPTED", color: adoptedColor, icon: Icons.favorite)
    : communityBadge(
        "AVAILABLE",
        color: AppColors.primaryElement,
        icon: Icons.volunteer_activism_outlined,
      );

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/chat_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/price_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/marketplace/repo/marketplace_repo.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

// actions used by both the listing page and My listings

// "Mark as sold" : the seller picks which chat buyer it went to (or someone else).
// That buyer gets a message in the chat and can rate the seller.
// Returns the updated listing , null when cancelled / failed.
Future<ListingDetail?> markListingSold(
  BuildContext context,
  int listingId,
) async {
  List<DirectChat> chats = [];
  try {
    chats = await ChatService.chatsForListing(listingId);
  } catch (e) {
    // Firestore not reachable : can still mark it sold to someone else
    debugPrint("load buyers failed: $e");
  }
  if (!context.mounted) return null;

  // null = cancelled , '' = someone else , otherwise the chat id
  String? picked = await showModalBottomSheet<String>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (context) => _BuyerPicker(chats: chats),
  );
  if (picked == null || !context.mounted) return null;

  DirectChat? chat = picked.isEmpty
      ? null
      : chats.firstWhere((c) => c.id == picked);
  try {
    var detail = await MarketplaceRepo.markSold(
      listingId,
      buyerUid: chat?.listing?.buyerUid,
    );
    // tells the buyer in the chat (sent in the background)
    if (chat != null) ChatService.markSoldTo(chat);
    toastInfo(
      msg: chat == null
          ? "Marked as sold"
          : "Marked as sold to ${chat.names[chat.listing!.buyerUid] ?? "the buyer"}",
    );
    return detail;
  } catch (e) {
    toastInfo(msg: marketErrorMessage(e));
    return null;
  }
}

class _BuyerPicker extends StatelessWidget {
  final List<DirectChat> chats;
  const _BuyerPicker({required this.chats});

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
              "Who bought it?",
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 8.h),
            child: Text(
              chats.isEmpty
                  ? "No one has chatted with you about this item yet."
                  : "The buyer you pick can rate you. Rating is optional for them.",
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
                for (var c in chats)
                  ListTile(
                    leading: _avatar(
                      c.avatars[c.listing!.buyerUid],
                      c.names[c.listing!.buyerUid] ?? "Buyer",
                    ),
                    title: Text(
                      c.names[c.listing!.buyerUid] ?? "Buyer",
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    onTap: () => Navigator.of(context).pop(c.id),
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
                  subtitle: const Text("Sold outside the app"),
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
}

Widget _avatar(String? url, String name) {
  return CircleAvatar(
    backgroundColor: AppColors.primaryElement.withValues(alpha: 0.12),
    backgroundImage: url != null && url.isNotEmpty ? NetworkImage(url) : null,
    child: url != null && url.isNotEmpty
        ? null
        : Text(
            name.isEmpty ? "?" : name.characters.first.toUpperCase(),
            style: const TextStyle(
              color: AppColors.primaryElement,
              fontWeight: FontWeight.w700,
            ),
          ),
  );
}

// round avatar with the first letter when there is no photo
Widget userAvatar(String? url, String name, {double radius = 20}) {
  return SizedBox(
    width: radius * 2,
    height: radius * 2,
    child: FittedBox(child: _avatar(url, name)),
  );
}

// the system share sheet with the listing link (opens the app on another phone)
Future<void> shareListing(ListingDetail listing) async {
  String price = listing.price == 0 ? "FREE" : formatRM(listing.price);
  await SharePlus.instance.share(
    ShareParams(
      subject: listing.title,
      text:
          "$price · ${listing.title}\nFound on Smart Pet Care Marketplace\n${listing.shareUrl}",
    ),
  );
}

// delete with a confirm , true when deleted
Future<bool> deleteListingConfirmed(BuildContext context, int listingId) async {
  bool ok = await confirmDialog(
    context,
    title: "Delete listing?",
    message: "This removes the listing and its photos. This can't be undone.",
  );
  if (!ok) return false;
  try {
    await MarketplaceRepo.delete(listingId);
    toastInfo(msg: "Listing deleted");
    return true;
  } catch (e) {
    toastInfo(msg: marketErrorMessage(e));
    return false;
  }
}

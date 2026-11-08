import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/phone_format.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/profile/provider/edit_profile_state.dart';
part 'edit_profile_notifier.g.dart';

// call , whatsapp , email (what the server accepts in contact_channels)
const contactChannelValues = ["call", "whatsapp", "email"];
// at least this many must be picked
const minContactChannels = 2;

@riverpod
class EditProfileNotifier extends _$EditProfileNotifier {
  @override
  EditProfileState build() {
    return EditProfileState.from(Global.storageService.getUserProfile());
  }

  void onNameChange(String value) {
    state = state.copyWith(name: value);
  }

  void onPhoneChange(String value) {
    state = state.copyWith(phone: value);
  }

  void toggleChannel(String channel) {
    Set<String> channels = {...state.contactChannels};
    if (!channels.remove(channel)) channels.add(channel);
    state = state.copyWith(contactChannels: channels);
  }

  void onShowContactChange(bool value) {
    state = state.copyWith(showContact: value);
  }

  void onPhotoPicked(File file) {
    state = state.copyWith(newPhoto: file, removePhoto: false);
  }

  void onRemovePhoto() {
    state = state.copyWith(clearPhoto: true, removePhoto: true);
  }

  void setSaving(bool value) {
    state = state.copyWith(isSaving: value);
  }

  // null when ok , else the message to show
  String? validate() {
    String name = state.name.trim();
    String phone = state.phone.trim();
    // call / whatsapp need a number
    bool needsPhone =
        state.contactChannels.contains("call") ||
        state.contactChannels.contains("whatsapp");
    // the empty fields show their own red message
    if (name.isEmpty || (needsPhone && !state.phoneLocked && phone.isEmpty)) {
      return tr.fillMissingDetails;
    }
    if (name.length < 2 || name.length > 100) return tr.nameRule;
    if (!state.phoneLocked &&
        phone.isNotEmpty &&
        normalizePhone(phone) == null) {
      return tr.phoneInvalidGeneric;
    }
    if (state.contactChannels.length < minContactChannels) {
      return tr.contactAtLeastTwo;
    }
    return null;
  }

  // body of PUT /me , only what changed (the photo is added by the controller after uploading)
  Map<String, dynamic> changes() {
    final original = state.original;
    String name = state.name.trim();
    String typed = state.phone.trim();
    String phone = typed.isEmpty ? "" : (normalizePhone(typed) ?? typed);
    // same order as the chips , so a changed order is not a change
    List<String> channels = contactChannelValues
        .where(state.contactChannels.contains)
        .toList();
    List<String> oldChannels = contactChannelValues
        .where(original.contact_channels.contains)
        .toList();

    return {
      if (name != (original.name ?? "")) "name": name,
      if (!state.phoneLocked && phone != (original.phone ?? "")) "phone": phone,
      if (channels.join(",") != oldChannels.join(","))
        "contact_channels": channels,
      if (state.showContact != original.show_contact)
        "show_contact": state.showContact,
    };
  }
}

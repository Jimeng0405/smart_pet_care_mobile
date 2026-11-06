import 'dart:io';

import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/pages/profile/provider/edit_profile_notifier.dart';

class EditProfileState {
  // the profile when the page opened , save only sends what changed from it
  final UserProfile original;
  final String name;
  final String phone;
  final Set<String> contactChannels;
  final bool showContact;
  // picked , not uploaded yet
  final File? newPhoto;
  // "Remove photo" was tapped
  final bool removePhoto;
  final bool isSaving;

  EditProfileState({
    required this.original,
    this.name = "",
    this.phone = "",
    this.contactChannels = const {},
    this.showContact = false,
    this.newPhoto,
    this.removePhoto = false,
    this.isSaving = false,
  });

  factory EditProfileState.from(UserProfile user) {
    return EditProfileState(
      original: user,
      name: user.name ?? "",
      phone: user.phone ?? "",
      // only the channels that still exist (SMS was removed)
      contactChannels: user.contact_channels
          .where(contactChannelValues.contains)
          .toSet(),
      showContact: user.show_contact,
    );
  }

  // phone accounts sign in with their number , it can't be edited
  bool get phoneLocked => original.type == UserProfile.typePhone;

  // clearPhoto : back to no new photo (when removing)
  EditProfileState copyWith({
    String? name,
    String? phone,
    Set<String>? contactChannels,
    bool? showContact,
    File? newPhoto,
    bool clearPhoto = false,
    bool? removePhoto,
    bool? isSaving,
  }) {
    return EditProfileState(
      original: original,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      contactChannels: contactChannels ?? this.contactChannels,
      showContact: showContact ?? this.showContact,
      newPhoto: clearPhoto ? null : newPhoto ?? this.newPhoto,
      removePhoto: removePhoto ?? this.removePhoto,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

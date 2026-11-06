import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/pets/controller/pet_pdf.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_notifier.dart';
import 'package:smart_pet_care/pages/pets/provider/pet_qr_notifier.dart';

class PetQrController {
  // the QR card on the page , turned into a picture for save / share
  final GlobalKey tagKey = GlobalKey();

  PetQrController();

  Future<void> init(WidgetRef ref, {int? petId}) {
    return ref.read(petQrProvider.notifier).init(petId: petId);
  }

  // lost mode , message , show contact : PUT /pets/:id , the page shows the change after it saved
  Future<bool> update(WidgetRef ref, Map<String, dynamic> changes) async {
    try {
      await ref.read(petQrProvider.notifier).update(changes);
      return true;
    } catch (e) {
      if (kDebugMode) {
        print("Update pet qr failed: $e");
      }
      toastInfo(msg: petsErrorMessage(e));
      return false;
    }
  }

  Future<void> setLost(WidgetRef ref, bool lost) async {
    if (await update(ref, {"lost": lost})) {
      toastInfo(msg: lost ? tr.lostModeOn : tr.lostModeOff);
    }
  }

  // true : saved
  Future<bool> saveMessage(WidgetRef ref, String message) async {
    if (await update(ref, {"lost_message": message.trim()})) {
      toastInfo(msg: tr.lostMessageSaved);
      return true;
    }
    return false;
  }

  // the card as a png , 3x so it prints sharp
  Future<Uint8List?> _tagPng() async {
    final boundary =
        tagKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    ui.Image image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data?.buffer.asUint8List();
  }

  // into the phone's photos
  Future<void> saveImage(PetItem pet) async {
    try {
      Uint8List? png = await _tagPng();
      if (png == null) return;
      if (!await Gal.hasAccess(toAlbum: false) &&
          !await Gal.requestAccess(toAlbum: false)) {
        toastInfo(msg: tr.photoPermissionDenied);
        return;
      }
      await Gal.putImageBytes(
        png,
        name: "${pdfFileName(pet.name ?? "pet")}_qr",
      );
      toastInfo(msg: tr.qrSaved);
    } catch (e) {
      if (kDebugMode) {
        print("Save qr failed: $e");
      }
      toastInfo(msg: tr.qrSaveFailed);
    }
  }

  // the share sheet (WhatsApp , email , print , save ...)
  Future<void> shareImage(PetItem pet) async {
    try {
      Uint8List? png = await _tagPng();
      if (png == null) return;
      final dir = await getTemporaryDirectory();
      final file = File("${dir.path}/${pdfFileName(pet.name ?? "pet")}_qr.png");
      await file.writeAsBytes(png);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text: tr.qrShareText(pet.name ?? ""),
        ),
      );
    } catch (e) {
      if (kDebugMode) {
        print("Share qr failed: $e");
      }
      toastInfo(msg: tr.qrSaveFailed);
    }
  }

  Future<void> copyLink(PetItem pet) async {
    if (pet.qr_url == null) return;
    await Clipboard.setData(ClipboardData(text: pet.qr_url!));
    toastInfo(msg: tr.linkCopied);
  }
}

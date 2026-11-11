import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart' hide Path;
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/constants.dart';

// shared by the Community pages (Lost & Found , Stray Adoption)

const Color lostColor = Color(0xFFE53935);
const Color reunitedColor = Color(0xFF2E7D32);
const Color adoptedColor = Color(0xFF6A1B9A);

// -------------------------------------------------------------------------
// small pieces
// -------------------------------------------------------------------------

// rounded pill , exp : LOST , REUNITED , 2.5 km
Widget communityBadge(
  String text, {
  required Color color,
  IconData? icon,
  bool filled = true,
}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
    decoration: BoxDecoration(
      color: filled ? color : color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(6.r),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 12.sp, color: filled ? Colors.white : color),
          SizedBox(width: 3.w),
        ],
        Text(
          text,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w700,
            color: filled ? Colors.white : color,
          ),
        ),
      ],
    ),
  );
}

// icon + text on one line , exp : 📍 Taman Tasik Titiwangsa
Widget iconLine(
  IconData icon,
  String text, {
  double size = 13,
  Color? color,
  int maxLines = 1,
}) {
  Color c = color ?? AppColors.primarySecondaryElementText;
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: EdgeInsets.only(top: 1.h),
        child: Icon(icon, size: (size + 2).sp, color: c),
      ),
      SizedBox(width: 4.w),
      Expanded(
        child: Text(
          text,
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: size.sp, color: c),
        ),
      ),
    ],
  );
}

// grey rounded tag , exp : Vaccinated , Male
Widget infoTag(IconData icon, String text, {Color? color}) => Container(
  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
  decoration: BoxDecoration(
    color:
        color?.withValues(alpha: 0.1) ?? AppColors.primarySecondaryBackground,
    borderRadius: BorderRadius.circular(8.r),
  ),
  child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(
        icon,
        size: 16.sp,
        color: color ?? AppColors.primarySecondaryElementText,
      ),
      SizedBox(width: 5.w),
      Text(
        text,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w500,
          color: color ?? AppColors.primaryText,
        ),
      ),
    ],
  ),
);

Widget sectionDivider() => Padding(
  padding: EdgeInsets.symmetric(vertical: 16.h),
  child: Divider(height: 1, color: Colors.grey.withValues(alpha: 0.2)),
);

Widget sectionTitle(String text) => Padding(
  padding: EdgeInsets.only(bottom: 8.h),
  child: Text(
    text,
    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
  ),
);

// "All  Dog  Cat  Rabbit ..." , null = all
List<Widget> speciesChips({
  required String? selected,
  required void Function(String? species) onSelect,
}) {
  return [
    marketChip(
      label: tr.all,
      selected: selected == null,
      onTap: () => onSelect(null),
    ),
    for (var s in communitySpecies) ...[
      SizedBox(width: 8.w),
      marketChip(
        label: communitySpeciesLabel(s),
        icon: communitySpeciesIcon(s),
        selected: selected == s,
        onTap: () => onSelect(s),
      ),
    ],
  ];
}

// -------------------------------------------------------------------------
// maps
// -------------------------------------------------------------------------

TileLayer osmTiles() => TileLayer(
  urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
  userAgentPackageName: "com.smartpetcare.app",
);

// the blue dot of my location
Marker myLocationMarker(LatLng point) => Marker(
  point: point,
  width: 22.w,
  height: 22.w,
  child: Container(
    decoration: BoxDecoration(
      color: const Color(0xFF1E88E5),
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 3),
      boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
    ),
  ),
);

// a round photo pin with a point under it , exp : a lost pet on the map
class PhotoPin extends StatelessWidget {
  final String? photo;
  final Color color;
  final bool selected;
  const PhotoPin({
    super.key,
    this.photo,
    this.color = lostColor,
    this.selected = false,
  });

  static double get width => 52.w;
  static double get height => 62.w;

  @override
  Widget build(BuildContext context) {
    double size = selected ? 50.w : 44.w;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: size,
          height: size,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 5)],
          ),
          child: ClipOval(child: listingPhoto(photo, iconSize: 16.sp)),
        ),
        CustomPaint(size: Size(12.w, 8.w), painter: _PinTip(color)),
      ],
    );
  }
}

class _PinTip extends CustomPainter {
  final Color color;
  _PinTip(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    var path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _PinTip oldDelegate) =>
      oldDelegate.color != color;
}

// the classic red map pin , its tip sits on the point
Marker pointMarker(LatLng point, {Color color = lostColor}) => Marker(
  point: point,
  width: 44.w,
  height: 44.w,
  alignment: Alignment.topCenter,
  child: Icon(Icons.location_on, color: color, size: 44.w),
);

// a small map that can't be moved , exp : the last-seen spot on the post page
// tap -> onTap (exp : open it in Google Maps)
Widget staticMap(
  LatLng point, {
  double? height,
  double zoom = 15,
  Color color = lostColor,
  VoidCallback? onTap,
  // adoption listings show the area , not the exact spot
  bool showArea = false,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(14.r),
    child: SizedBox(
      height: height ?? 160.h,
      child: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: point,
              initialZoom: zoom,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.none,
              ),
            ),
            children: [
              osmTiles(),
              if (showArea)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: point,
                      radius: 400,
                      useRadiusInMeter: true,
                      color: color.withValues(alpha: 0.15),
                      borderColor: color.withValues(alpha: 0.6),
                      borderStrokeWidth: 2,
                    ),
                  ],
                )
              else
                MarkerLayer(markers: [pointMarker(point, color: color)]),
            ],
          ),
          if (onTap != null)
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: onTap),
              ),
            ),
        ],
      ),
    ),
  );
}

// -------------------------------------------------------------------------
// cards
// -------------------------------------------------------------------------

// a row in the Lost & Found list : photo , name , looks , where / when last seen
class LostPostTile extends StatelessWidget {
  final LostPost post;
  final VoidCallback onTap;
  const LostPostTile({super.key, required this.post, required this.onTap});

  @override
  Widget build(BuildContext context) {
    var looks = [
      communitySpeciesLabel(post.species),
      if (post.breed != null && post.breed!.isNotEmpty) post.breed!,
      post.colour,
    ].join(" · ");
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: SizedBox(
                width: 96.w,
                height: 96.w,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    listingPhoto(post.coverUrl),
                    Positioned(
                      left: 6.w,
                      top: 6.w,
                      child: post.isReunited
                          ? communityBadge(tr.badgeReunited, color: reunitedColor)
                          : communityBadge(tr.badgeLost, color: lostColor),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          post.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryText,
                          ),
                        ),
                      ),
                      if (post.distanceKm != null)
                        communityBadge(
                          distanceText(post.distanceKm!),
                          color: AppColors.primaryElement,
                          icon: Icons.near_me_outlined,
                          filled: false,
                        ),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    looks,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.primaryText,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  iconLine(
                    Icons.location_on_outlined,
                    post.lastSeenPlace?.isNotEmpty == true
                        ? post.lastSeenPlace!
                        : tr.pinnedOnMap,
                  ),
                  SizedBox(height: 3.h),
                  iconLine(Icons.schedule, lastSeenText(post.lastSeenAt)),
                  if (post.isMine && !post.isReunited && post.expiresAt != null)
                    Padding(
                      padding: EdgeInsets.only(top: 3.h),
                      child: iconLine(
                        Icons.timer_outlined,
                        expiresInText(post.expiresAt!),
                        size: 12,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// a card in the 2-column Adoption grid : photo , name , age · gender , area
class AdoptionCard extends StatelessWidget {
  final AdoptionAnimal animal;
  final VoidCallback onTap;
  const AdoptionCard({super.key, required this.animal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  listingPhoto(animal.coverUrl),
                  if (animal.isAdopted)
                    Positioned(
                      left: 6.w,
                      top: 6.w,
                      child: communityBadge(tr.badgeAdopted, color: adoptedColor),
                    ),
                  if (animal.distanceKm != null)
                    Positioned(
                      right: 6.w,
                      bottom: 6.w,
                      child: photoBadge(distanceText(animal.distanceKm!)),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Row(
            children: [
              Flexible(
                child: Text(
                  animal.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                  ),
                ),
              ),
              SizedBox(width: 4.w),
              Icon(
                communityGenderIcon(animal.gender),
                size: 16.sp,
                color: animal.gender == "female"
                    ? const Color(0xFFD81B60)
                    : animal.gender == "male"
                    ? const Color(0xFF1E88E5)
                    : AppColors.primarySecondaryElementText,
              ),
            ],
          ),
          Text(
            "${communitySpeciesLabel(animal.species)} · ${estimatedAge(animal.ageMonths)}",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13.sp, color: AppColors.primaryText),
          ),
          SizedBox(height: 2.h),
          iconLine(Icons.location_on_outlined, animal.areaLabel, size: 12),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------------------
// filter sheets
// -------------------------------------------------------------------------

Future<T?> _showSheet<T>(BuildContext context, Widget child) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (context) => child,
  );
}

// one group of choice chips in a filter sheet , null = any
class _ChoiceGroup<T> extends StatelessWidget {
  final String title;
  final List<T> values;
  final T? selected;
  final String Function(T value) label;
  final ValueChanged<T?> onChanged;
  final bool enabled;
  final String? note;

  const _ChoiceGroup({
    required this.title,
    required this.values,
    required this.selected,
    required this.label,
    required this.onChanged,
    this.enabled = true,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    Widget chip(String text, bool isSelected, VoidCallback onTap) => ChoiceChip(
      label: Text(text),
      selected: isSelected,
      showCheckmark: false,
      onSelected: enabled ? (_) => onTap() : null,
      selectedColor: AppColors.primaryElement.withValues(alpha: 0.15),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.primaryElement : AppColors.primaryText,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
        ),
        if (note != null)
          Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Text(
              note!,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
          ),
        SizedBox(height: 8.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            chip(tr.any, selected == null, () => onChanged(null)),
            for (var v in values)
              chip(label(v), selected == v, () => onChanged(v)),
          ],
        ),
        SizedBox(height: 18.h),
      ],
    );
  }
}

Widget _sheetFrame({
  required BuildContext context,
  required String title,
  required List<Widget> children,
  required VoidCallback onReset,
  required VoidCallback onApply,
}) {
  return Padding(
    padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 16.h),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            TextButton(onPressed: onReset, child: Text(tr.reset)),
          ],
        ),
        SizedBox(height: 8.h),
        ...children,
        SizedBox(
          width: double.infinity,
          height: 48.h,
          child: FilledButton(
            onPressed: onApply,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primaryElement,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(tr.showResults),
          ),
        ),
      ],
    ),
  );
}

// distance + last seen (species has its own chips) , null = cancelled
Future<LostFilter?> showLostFilterSheet(
  BuildContext context,
  LostFilter current, {
  required bool hasLocation,
}) {
  return _showSheet<LostFilter>(
    context,
    StatefulBuilder(
      builder: (context, setState) {
        var f = current;
        return _sheetFrame(
          context: context,
          title: tr.filters,
          onReset: () =>
              Navigator.of(context).pop(LostFilter(species: current.species)),
          onApply: () => Navigator.of(context).pop(f),
          children: [
            _ChoiceGroup<double>(
              title: tr.distanceFromMe,
              values: distanceChoices,
              selected: f.withinKm,
              label: kmChoiceLabel,
              enabled: hasLocation,
              note: hasLocation
                  ? null
                  : tr.turnOnLocationToFilter,
              onChanged: (v) => setState(
                () =>
                    current = f.copyWith(withinKm: v, clearWithinKm: v == null),
              ),
            ),
            _ChoiceGroup<int>(
              title: tr.lastSeenWithin,
              values: lastSeenChoices,
              selected: f.lastSeenDays,
              label: lastSeenChoiceLabel,
              onChanged: (v) => setState(
                () => current = f.copyWith(
                  lastSeenDays: v,
                  clearLastSeenDays: v == null,
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

// gender + age + distance (species has its own chips) , null = cancelled
Future<AdoptionFilter?> showAdoptionFilterSheet(
  BuildContext context,
  AdoptionFilter current, {
  required bool hasLocation,
}) {
  return _showSheet<AdoptionFilter>(
    context,
    StatefulBuilder(
      builder: (context, setState) {
        var f = current;
        return _sheetFrame(
          context: context,
          title: tr.filters,
          onReset: () =>
              Navigator.of(context)
                  .pop(AdoptionFilter(species: current.species)),
          onApply: () => Navigator.of(context).pop(f),
          children: [
            _ChoiceGroup<String>(
              title: tr.ageEstimated,
              values: adoptionAgeGroups,
              selected: f.age,
              label: ageGroupLabel,
              onChanged: (v) => setState(
                () => current = f.copyWith(age: v, clearAge: v == null),
              ),
            ),
            _ChoiceGroup<String>(
              title: tr.gender,
              values: const ["male", "female"],
              selected: f.gender,
              label: communityGenderLabel,
              onChanged: (v) => setState(
                () => current = f.copyWith(gender: v, clearGender: v == null),
              ),
            ),
            _ChoiceGroup<double>(
              title: tr.distanceFromMe,
              values: distanceChoices,
              selected: f.withinKm,
              label: kmChoiceLabel,
              enabled: hasLocation,
              note: hasLocation
                  ? null
                  : tr.turnOnLocationToFilter,
              onChanged: (v) => setState(
                () =>
                    current = f.copyWith(withinKm: v, clearWithinKm: v == null),
              ),
            ),
          ],
        );
      },
    ),
  );
}

// -------------------------------------------------------------------------
// photos on the create / edit forms
// -------------------------------------------------------------------------

// a photo already on the server (serverPath) or just picked on this phone (localPath)
class FormPhoto {
  final String? serverPath;
  final String? localPath;
  const FormPhoto.server(String path) : serverPath = path, localPath = null;
  const FormPhoto.local(String path) : serverPath = null, localPath = path;
}

// gallery (several) or camera , returns the new local photos (empty = cancelled)
Future<List<FormPhoto>> pickFormPhotos(
  BuildContext context, {
  required int remaining,
}) async {
  if (remaining <= 0) return [];
  var source = await showModalBottomSheet<ImageSource>(
    context: context,
    useSafeArea: true,
    builder: (context) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.photo_library_outlined),
          title: Text(tr.chooseFromGallery),
          onTap: () => Navigator.of(context).pop(ImageSource.gallery),
        ),
        ListTile(
          leading: const Icon(Icons.photo_camera_outlined),
          title: Text(tr.takePhoto),
          onTap: () => Navigator.of(context).pop(ImageSource.camera),
        ),
        SizedBox(height: 8.h),
      ],
    ),
  );
  if (source == null) return [];
  var picker = ImagePicker();
  try {
    List<XFile> picked;
    if (source == ImageSource.camera || remaining == 1) {
      var one = await picker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 80,
      );
      picked = one == null ? [] : [one];
    } else {
      picked = await picker.pickMultiImage(
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 80,
        limit: remaining,
      );
    }
    if (picked.length > remaining) {
      toastInfo(msg: tr.onlyFirstPhotosAdded(remaining));
    }
    return picked.take(remaining).map((f) => FormPhoto.local(f.path)).toList();
  } catch (e) {
    debugPrint("pick photos failed: $e");
    toastInfo(msg: tr.cannotOpenPhotos);
    return [];
  }
}

// 4 per row , the first is the cover , tap one to make it the cover , x removes it
class FormPhotoGrid extends StatelessWidget {
  final List<FormPhoto> photos;
  final int max;
  final bool enabled;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;
  final ValueChanged<int> onMakeCover;

  const FormPhotoGrid({
    super.key,
    required this.photos,
    required this.max,
    required this.onAdd,
    required this.onRemove,
    required this.onMakeCover,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8.w,
      crossAxisSpacing: 8.w,
      children: [
        for (int i = 0; i < photos.length; i++)
          Stack(
            fit: StackFit.expand,
            children: [
              GestureDetector(
                onTap: enabled ? () => onMakeCover(i) : null,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      photos[i].localPath != null
                          ? Image.file(
                              File(photos[i].localPath!),
                              fit: BoxFit.cover,
                              cacheWidth: 300,
                            )
                          : listingPhoto(photos[i].serverPath),
                      if (i == 0)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            color: Colors.black54,
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                            child: Text(
                              tr.cover,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 4.w,
                right: 4.w,
                child: GestureDetector(
                  onTap: enabled ? () => onRemove(i) : null,
                  child: Container(
                    width: 22.w,
                    height: 22.w,
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 14.w, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        if (photos.length < max)
          GestureDetector(
            onTap: enabled ? onAdd : null,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primaryElement.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: AppColors.primaryElement.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    color: AppColors.primaryElement,
                    size: 24.sp,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    tr.addShort,
                    style: TextStyle(
                      color: AppColors.primaryElement,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// uploads the local photos , keeps the order , returns every server path
Future<List<String>> uploadFormPhotos(
  List<FormPhoto> photos,
  Future<List<String>> Function(List<String> localPaths) upload,
) async {
  var local = photos
      .where((p) => p.localPath != null)
      .map((p) => p.localPath!)
      .toList();
  var uploaded = await upload(local);
  int next = 0;
  return [for (var p in photos) p.serverPath ?? uploaded[next++]];
}

// form field label with an optional hint on the right , exp : Breed   Optional
Widget formLabel(String text, {String? trailing}) => Padding(
  padding: EdgeInsets.only(bottom: 8.h),
  child: Row(
    children: [
      Text(
        text,
        style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
      ),
      const Spacer(),
      if (trailing != null)
        Text(
          trailing,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.primarySecondaryElementText,
          ),
        ),
    ],
  ),
);

Widget formError(String text) => Padding(
  padding: EdgeInsets.only(top: 6.h),
  child: Text(
    text,
    style: TextStyle(color: AppColors.primaryElementError, fontSize: 12.sp),
  ),
);

InputDecoration formDecoration(String hint, {IconData? icon}) =>
    InputDecoration(
      hintText: hint,
      prefixIcon: icon == null ? null : Icon(icon),
      filled: true,
      fillColor: AppColors.primarySecondaryBackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
    );

// choice chips with the app colour , exp : species on the forms
Widget formChoiceChip({
  required String label,
  required bool selected,
  required VoidCallback onTap,
  IconData? icon,
}) {
  return ChoiceChip(
    avatar: icon == null
        ? null
        : Icon(
            icon,
            size: 16.sp,
            color: selected ? AppColors.primaryElement : AppColors.primaryText,
          ),
    label: Text(label),
    selected: selected,
    showCheckmark: false,
    selectedColor: AppColors.primaryElement.withValues(alpha: 0.15),
    labelStyle: TextStyle(
      color: selected ? AppColors.primaryElement : AppColors.primaryText,
      fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
    ),
    onSelected: (_) => onTap(),
  );
}

// the big button at the bottom of a form
Widget formSubmitButton({
  required String text,
  required bool busy,
  required VoidCallback onPressed,
}) {
  return SizedBox(
    height: 50.h,
    child: FilledButton(
      onPressed: busy ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryElement,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      child: busy
          ? SizedBox(
              width: 22.w,
              height: 22.w,
              child: const CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Colors.white,
              ),
            )
          : Text(
              text,
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
            ),
    ),
  );
}

// -------------------------------------------------------------------------
// detail pages
// -------------------------------------------------------------------------

// round dark button on top of a photo , exp : back , ⋯
Widget photoCircleButton({required Widget child}) => Padding(
  padding: EdgeInsets.all(6.w),
  child: Material(
    color: Colors.black.withValues(alpha: 0.35),
    shape: const CircleBorder(),
    child: child,
  ),
);

// owner menu on the photo : value -> label (a "delete" value is shown in red)
Widget photoMenuButton({
  required Map<String, String> items,
  required ValueChanged<String> onSelected,
}) {
  return photoCircleButton(
    child: PopupMenuButton<String>(
      icon: Icon(Icons.more_horiz, color: Colors.white, size: 21.sp),
      onSelected: onSelected,
      itemBuilder: (context) => [
        for (var e in items.entries)
          PopupMenuItem(
            value: e.key,
            child: Text(
              e.value,
              style: e.key == "delete"
                  ? TextStyle(color: AppColors.primaryElementError)
                  : null,
            ),
          ),
      ],
    ),
  );
}

// square photos you can swipe , with dots , tap -> full screen
class PhotoHeader extends StatefulWidget {
  final List<String> photos;
  final List<Widget> actions;
  const PhotoHeader({super.key, required this.photos, this.actions = const []});

  @override
  State<PhotoHeader> createState() => _PhotoHeaderState();
}

class _PhotoHeaderState extends State<PhotoHeader> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    var photos = widget.photos;
    return SliverAppBar(
      expandedHeight: MediaQuery.of(context).size.width,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.primaryBackground,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leading: photoCircleButton(
        child: IconButton(
          tooltip: tr.back,
          onPressed: () => Navigator.of(context).maybePop(),
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 21.sp),
        ),
      ),
      actions: widget.actions,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              itemCount: photos.isEmpty ? 1 : photos.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (context, i) => GestureDetector(
                onTap: photos.isEmpty
                    ? null
                    : () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              _PhotoViewer(photos: photos, initial: i),
                        ),
                      ),
                child: listingPhoto(
                  photos.isEmpty ? null : photos[i],
                  iconSize: 48.sp,
                ),
              ),
            ),
            if (photos.length > 1)
              Positioned(
                bottom: 12.h,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < photos.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.symmetric(horizontal: 3.w),
                        width: i == _index ? 16.w : 7.w,
                        height: 7.w,
                        decoration: BoxDecoration(
                          color: i == _index
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(4.r),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 3),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// full screen photos , pinch to zoom
class _PhotoViewer extends StatelessWidget {
  final List<String> photos;
  final int initial;
  const _PhotoViewer({required this.photos, required this.initial});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: PageView.builder(
        controller: PageController(initialPage: initial),
        itemCount: photos.length,
        itemBuilder: (context, i) => InteractiveViewer(
          maxScale: 4,
          child: Center(child: listingPhoto(photos[i], fit: BoxFit.contain)),
        ),
      ),
    );
  }
}

// the loading / not found / error page before a detail is loaded
Widget detailPlaceholder({
  required String? error,
  required bool notFound,
  required String notFoundTitle,
  required VoidCallback onRetry,
}) {
  return Scaffold(
    backgroundColor: AppColors.primaryBackground,
    appBar: AppBar(
      backgroundColor: AppColors.primaryBackground,
      surfaceTintColor: Colors.transparent,
    ),
    body: error == null
        ? Center(
            child: CircularProgressIndicator(color: AppColors.primaryElement),
          )
        : notFound
        ? marketEmptyState(
            icon: Icons.search_off_rounded,
            title: notFoundTitle,
            message: tr.mayHaveBeenRemoved,
          )
        : marketEmptyState(
            icon: Icons.wifi_off_rounded,
            title: tr.cannotLoadPage,
            message: error,
            actionText: tr.tryAgain,
            onAction: onRetry,
          ),
  );
}

// the bottom bar of a detail page : one or two big buttons
Widget detailBottomBar(List<Widget> children) => Container(
  decoration: BoxDecoration(
    color: AppColors.primaryBackground,
    border: Border(top: BorderSide(color: Colors.grey.withValues(alpha: 0.2))),
  ),
  child: SafeArea(
    child: Padding(
      padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 10.h),
      child: Row(children: children),
    ),
  ),
);

Widget primaryButton(
  String text,
  IconData icon,
  VoidCallback? onTap, {
  bool busy = false,
  Color? color,
}) => Expanded(
  child: SizedBox(
    height: 48.h,
    child: FilledButton.icon(
      onPressed: busy ? null : onTap,
      icon: busy
          ? SizedBox(
              width: 18.w,
              height: 18.w,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Icon(icon, size: 20.sp),
      label: Text(
        text,
        style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
      ),
      style: FilledButton.styleFrom(
        backgroundColor: color ?? AppColors.primaryElement,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    ),
  ),
);

Widget secondaryButton(
  String text,
  IconData icon,
  VoidCallback? onTap, {
  Color? color,
}) => Expanded(
  child: SizedBox(
    height: 48.h,
    child: OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 20.sp),
      label: Text(
        text,
        style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: color ?? AppColors.primaryElement,
        side: BorderSide(color: color ?? AppColors.primaryElement),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    ),
  ),
);

// a coloured note at the top of a detail page , exp : This post is reunited
Widget statusBanner({
  required IconData icon,
  required Color color,
  required String title,
  required String text,
}) {
  return Container(
    width: double.infinity,
    margin: EdgeInsets.only(bottom: 14.h),
    padding: EdgeInsets.all(12.w),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: Row(
      children: [
        Icon(icon, color: color, size: 22.sp),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 2.h),
              Text(text, style: TextStyle(fontSize: 13.sp)),
            ],
          ),
        ),
      ],
    ),
  );
}

// "Posted by" row with the avatar
Widget posterRow(CommunityUser user, {required bool isMe, String? subtitle}) {
  return Row(
    children: [
      CircleAvatar(
        radius: 22.r,
        backgroundColor: AppColors.primaryElement.withValues(alpha: 0.12),
        backgroundImage: user.avatar != null && user.avatar!.isNotEmpty
            ? NetworkImage(AppConstants.fileUrl(user.avatar!))
            : null,
        child: user.avatar != null && user.avatar!.isNotEmpty
            ? null
            : Text(
                user.name.isEmpty
                    ? "?"
                    : user.name.characters.first.toUpperCase(),
                style: TextStyle(
                  color: AppColors.primaryElement,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
      SizedBox(width: 12.w),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isMe ? "${user.name} (you)" : user.name,
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
            ),
            if (subtitle != null) ...[
              SizedBox(height: 2.h),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.primarySecondaryElementText,
                ),
              ),
            ],
          ],
        ),
      ),
    ],
  );
}

// a paragraph under a section title , "Not provided." when empty
Widget bodyText(String? text, {String? empty}) => Text(
  (text == null || text.trim().isEmpty) ? (empty ?? tr.notProvided) : text,
  style: TextStyle(
    fontSize: 14.sp,
    height: 1.45,
    color: (text == null || text.trim().isEmpty)
        ? AppColors.primarySecondaryElementText
        : AppColors.primaryText,
  ),
);

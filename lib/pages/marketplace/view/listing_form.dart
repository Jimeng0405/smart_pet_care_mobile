import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/marketplace/repo/marketplace_repo.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

const int _maxPhotos = 8;

// a photo already on the server (serverPath) or just picked on this phone (localPath)
class _Photo {
  final String? serverPath;
  final String? localPath;
  const _Photo.server(String path) : serverPath = path, localPath = null;
  const _Photo.local(String path) : serverPath = null, localPath = path;
}

// Sell (new listing) and Edit (pass a ListingDetail) , pops with the saved ListingDetail
class ListingFormPage extends StatefulWidget {
  const ListingFormPage({super.key});

  @override
  State<ListingFormPage> createState() => _ListingFormPageState();
}

class _ListingFormPageState extends State<ListingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _description = TextEditingController();
  final _location = TextEditingController();
  final _picker = ImagePicker();

  ListingDetail? _editing;
  bool _initialised = false;
  List<_Photo> _photos = [];
  String? _category;
  String _condition = "used";
  bool _saving = false;
  bool _dirty = false;
  // shown under the photos / category when missing on submit
  bool _showErrors = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialised) return;
    _initialised = true;
    var args = ModalRoute.of(context)?.settings.arguments;
    if (args is ListingDetail) {
      _editing = args;
      _title.text = args.title;
      _price.text = args.price == args.price.roundToDouble()
          ? args.price.toStringAsFixed(0)
          : args.price.toStringAsFixed(2);
      _description.text = args.description ?? "";
      _location.text = args.location;
      _photos = args.photos.map((p) => _Photo.server(p)).toList();
      _category = args.category;
      _condition = args.condition;
    }
    for (var c in [_title, _price, _description, _location]) {
      c.addListener(_markDirty);
    }
  }

  void _markDirty() => _dirty = true;

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _description.dispose();
    _location.dispose();
    super.dispose();
  }

  Future<void> _addPhotos() async {
    int remaining = _maxPhotos - _photos.length;
    if (remaining <= 0) return;
    var source = await showModalBottomSheet<ImageSource>(
      context: context,
      useSafeArea: true,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: const Text("Choose from gallery"),
            onTap: () => Navigator.of(context).pop(ImageSource.gallery),
          ),
          ListTile(
            leading: const Icon(Icons.photo_camera_outlined),
            title: const Text("Take a photo"),
            onTap: () => Navigator.of(context).pop(ImageSource.camera),
          ),
          SizedBox(height: 8.h),
        ],
      ),
    );
    if (source == null) return;

    try {
      // smaller jpgs upload faster , 1600px still looks sharp full screen
      List<XFile> picked;
      if (source == ImageSource.camera || remaining == 1) {
        var one = await _picker.pickImage(
          source: source,
          maxWidth: 1600,
          maxHeight: 1600,
          imageQuality: 80,
        );
        picked = one == null ? [] : [one];
      } else {
        picked = await _picker.pickMultiImage(
          maxWidth: 1600,
          maxHeight: 1600,
          imageQuality: 80,
          limit: remaining,
        );
      }
      if (picked.isEmpty || !mounted) return;
      if (picked.length > remaining) {
        toastInfo(
          msg: "Only the first $remaining photos were added (max $_maxPhotos)",
        );
      }
      setState(() {
        _photos = [
          ..._photos,
          ...picked.take(remaining).map((f) => _Photo.local(f.path)),
        ];
        _dirty = true;
      });
    } catch (e) {
      debugPrint("pick photos failed: $e");
      toastInfo(msg: "Couldn't open photos. Please allow access in Settings.");
    }
  }

  void _removePhoto(int index) {
    setState(() {
      _photos.removeAt(index);
      _dirty = true;
    });
  }

  // tap a photo -> it becomes the cover (first photo)
  void _makeCover(int index) {
    if (index == 0) return;
    setState(() {
      _photos.insert(0, _photos.removeAt(index));
      _dirty = true;
    });
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    setState(() => _showErrors = true);
    bool fieldsOk = _formKey.currentState!.validate();
    if (!fieldsOk || _photos.isEmpty || _category == null) {
      toastInfo(msg: tr.fillMissingDetails);
      return;
    }

    setState(() => _saving = true);
    try {
      // upload the new photos , then keep the order the seller chose
      var local = _photos
          .where((p) => p.localPath != null)
          .map((p) => p.localPath!)
          .toList();
      var uploaded = await MarketplaceRepo.uploadPhotos(local);
      int next = 0;
      var paths = [for (var p in _photos) p.serverPath ?? uploaded[next++]];
      // uploaded once , a retry after a later error does not upload again
      setState(() => _photos = paths.map((p) => _Photo.server(p)).toList());

      var input = ListingInput(
        title: _title.text.trim(),
        description: _description.text.trim(),
        price: double.parse(_price.text.trim()),
        category: _category!,
        condition: _condition,
        location: _location.text.trim(),
        photos: paths,
      );
      var saved = _editing == null
          ? await MarketplaceRepo.create(input)
          : await MarketplaceRepo.update(_editing!.id, input);
      toastInfo(
        msg: _editing == null ? "Your listing is live!" : "Listing updated",
      );
      _dirty = false;
      if (mounted) Navigator.of(context).pop(saved);
    } catch (e) {
      toastInfo(msg: marketErrorMessage(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<bool> _confirmLeave() async {
    if (!_dirty || _saving) return !_saving;
    return confirmDialog(
      context,
      title: "Discard changes?",
      message: "Your changes to this listing will be lost.",
      confirmText: "Discard",
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isEdit = _editing != null;
    bool priceDropHint = isEdit;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (await _confirmLeave() && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: buildAppBar(title: isEdit ? "Edit listing" : "Sell an item"),
        body: Form(
          key: _formKey,
          // not a ListView : it drops off-screen fields , so they would skip validation
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _label("Photos", trailing: "${_photos.length}/$_maxPhotos"),
                Text(
                  "The first photo is the cover. Tap a photo to make it the cover.",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
                SizedBox(height: 10.h),
                _photoGrid(),
                if (_showErrors && _photos.isEmpty)
                  _errorText("Please add at least 1 photo"),
                SizedBox(height: 20.h),
                _label("Title"),
                TextFormField(
                  controller: _title,
                  maxLength: 80,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: _decoration("What are you selling?"),
                  validator: (v) => (v ?? "").trim().length < 3
                      ? "At least 3 characters"
                      : null,
                ),
                SizedBox(height: 8.h),
                _label("Price"),
                TextFormField(
                  controller: _price,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d{0,7}\.?\d{0,2}'),
                    ),
                  ],
                  decoration: _decoration("0 = free", prefix: "RM "),
                  validator: (v) {
                    double? price = double.tryParse((v ?? "").trim());
                    if (price == null) return "Please enter a price";
                    if (price > 1000000) return "Price is too high";
                    return null;
                  },
                ),
                if (priceDropHint)
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Text(
                      "Lower the price and buyers will see the old price crossed out.",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.primarySecondaryElementText,
                      ),
                    ),
                  ),
                SizedBox(height: 20.h),
                _label("Category"),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (var c in ListingCategory.defaults)
                      ChoiceChip(
                        label: Text(c.name),
                        selected: _category == c.slug,
                        showCheckmark: false,
                        selectedColor: AppColors.primaryElement.withValues(
                          alpha: 0.15,
                        ),
                        labelStyle: TextStyle(
                          color: _category == c.slug
                              ? AppColors.primaryElement
                              : AppColors.primaryText,
                          fontWeight: _category == c.slug
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                        onSelected: (_) => setState(() {
                          _category = c.slug;
                          _dirty = true;
                        }),
                      ),
                  ],
                ),
                if (_showErrors && _category == null)
                  _errorText("Please choose a category"),
                SizedBox(height: 20.h),
                _label("Condition"),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: "new",
                      label: Text("New"),
                      icon: Icon(Icons.auto_awesome_outlined),
                    ),
                    ButtonSegment(
                      value: "used",
                      label: Text("Used"),
                      icon: Icon(Icons.inventory_2_outlined),
                    ),
                  ],
                  selected: {_condition},
                  onSelectionChanged: (s) => setState(() {
                    _condition = s.first;
                    _dirty = true;
                  }),
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: AppColors.primaryElement
                        .withValues(alpha: 0.15),
                    selectedForegroundColor: AppColors.primaryElement,
                  ),
                ),
                SizedBox(height: 20.h),
                _label("Description", trailing: "Optional"),
                TextFormField(
                  controller: _description,
                  maxLength: 2000,
                  minLines: 3,
                  maxLines: 8,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: _decoration(
                    "Size, brand, how long it was used, any flaws...",
                  ),
                ),
                SizedBox(height: 8.h),
                _label("Meet-up area"),
                TextFormField(
                  controller: _location,
                  maxLength: 120,
                  textCapitalization: TextCapitalization.words,
                  decoration: _decoration(
                    "e.g. Sunway Pyramid, Subang Jaya",
                    icon: Icons.location_on_outlined,
                  ),
                  validator: (v) => (v ?? "").trim().length < 2
                      ? "Please enter a meet-up area"
                      : null,
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  height: 50.h,
                  child: FilledButton(
                    onPressed: _saving ? null : _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryElement,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: _saving
                        ? SizedBox(
                            width: 22.w,
                            height: 22.w,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            isEdit ? "Save changes" : "Publish listing",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _photoGrid() {
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8.w,
      crossAxisSpacing: 8.w,
      children: [
        for (int i = 0; i < _photos.length; i++)
          Stack(
            fit: StackFit.expand,
            children: [
              GestureDetector(
                onTap: _saving ? null : () => _makeCover(i),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _photos[i].localPath != null
                          ? Image.file(
                              File(_photos[i].localPath!),
                              fit: BoxFit.cover,
                              cacheWidth: 300,
                            )
                          : listingPhoto(_photos[i].serverPath),
                      if (i == 0)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            color: Colors.black54,
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                            child: Text(
                              "Cover",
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
              // small round "x" : removes the photo at once
              Positioned(
                top: 4.w,
                right: 4.w,
                child: GestureDetector(
                  onTap: _saving ? null : () => _removePhoto(i),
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
        if (_photos.length < _maxPhotos)
          GestureDetector(
            onTap: _saving ? null : _addPhotos,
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
                    "Add",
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

  Widget _label(String text, {String? trailing}) => Padding(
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

  Widget _errorText(String text) => Padding(
    padding: EdgeInsets.only(top: 6.h),
    child: Text(
      text,
      style: TextStyle(color: AppColors.primaryElementError, fontSize: 12.sp),
    ),
  );

  InputDecoration _decoration(String hint, {String? prefix, IconData? icon}) =>
      InputDecoration(
        hintText: hint,
        prefixText: prefix,
        prefixIcon: icon == null ? null : Icon(icon),
        filled: true,
        fillColor: AppColors.primarySecondaryBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      );
}

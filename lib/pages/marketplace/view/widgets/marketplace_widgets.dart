import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/common/utils/price_format.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// a listing photo from the backend (or a full url) , grey box while loading / when it fails
Widget listingPhoto(
  String? url, {
  BoxFit fit = BoxFit.cover,
  double? iconSize,
}) {
  Widget placeholder(IconData icon) => Container(
    color: const Color(0xFFE9E9EE),
    alignment: Alignment.center,
    child: Icon(
      icon,
      color: AppColors.primaryThirdElementText,
      size: iconSize ?? 28.sp,
    ),
  );
  if (url == null || url.isEmpty) return placeholder(Icons.image_outlined);
  return Image.network(
    AppConstants.fileUrl(url),
    fit: fit,
    // decode a smaller copy for the grid , saves memory with many cards
    cacheWidth: fit == BoxFit.cover ? 600 : null,
    loadingBuilder: (context, child, progress) =>
        progress == null ? child : placeholder(Icons.image_outlined),
    errorBuilder: (context, error, stack) =>
        placeholder(Icons.broken_image_outlined),
  );
}

// RM170 ~~RM200~~ , the old price only after a price drop
Widget priceRow({
  required double price,
  double? originalPrice,
  double fontSize = 15,
  FontWeight weight = FontWeight.w700,
}) {
  return Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: price == 0 ? tr.free : formatRM(price),
          style: TextStyle(
            fontSize: fontSize.sp,
            fontWeight: weight,
            color: AppColors.primaryText,
          ),
        ),
        if (originalPrice != null && originalPrice > price)
          TextSpan(
            text: "  ${formatRM(originalPrice)}",
            style: TextStyle(
              fontSize: (fontSize - 2).sp,
              color: AppColors.primarySecondaryElementText,
              decoration: TextDecoration.lineThrough,
              decorationColor: AppColors.primarySecondaryElementText,
            ),
          ),
      ],
    ),
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
  );
}

// small pill on top of a photo , exp : Just listed , SOLD
Widget photoBadge(String text, {Color? color, Color? textColor}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
    decoration: BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: BorderRadius.circular(6.r),
      boxShadow: [
        BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 4),
      ],
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w600,
        color: textColor ?? AppColors.primaryText,
      ),
    ),
  );
}

// one tile of the 2-column grid : square photo , "RM170 · title" , location
class ListingGridCard extends StatelessWidget {
  final ListingCard item;
  final VoidCallback onTap;

  const ListingGridCard({super.key, required this.item, required this.onTap});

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
            child: Stack(
              fit: StackFit.expand,
              children: [
                listingPhoto(item.coverUrl),
                if (item.isSold)
                  Container(color: Colors.black.withValues(alpha: 0.35)),
                Positioned(
                  left: 8.w,
                  top: 8.h,
                  child: item.isSold
                      ? photoBadge(
                          tr.badgeSold,
                          color: AppColors.primaryElementError,
                          textColor: Colors.white,
                        )
                      : item.isJustListed
                      ? photoBadge(tr.justListed)
                      : const SizedBox.shrink(),
                ),
                if (item.isFavourite)
                  Positioned(
                    right: 8.w,
                    top: 8.h,
                    child: Icon(
                      Icons.favorite,
                      color: Colors.white,
                      size: 20.sp,
                      shadows: const [
                        Shadow(color: Colors.black38, blurRadius: 6),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(4.w, 6.h, 4.w, 0),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: item.price == 0 ? tr.free : formatRM(item.price),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  if (item.originalPrice != null &&
                      item.originalPrice! > item.price)
                    TextSpan(
                      text: " ${formatRM(item.originalPrice!)}",
                      style: TextStyle(
                        color: AppColors.primarySecondaryElementText,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: AppColors.primarySecondaryElementText,
                      ),
                    ),
                  TextSpan(text: " · ${item.title}"),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14.sp, color: AppColors.primaryText),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(4.w, 2.h, 4.w, 0),
            child: Text(
              item.location,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// edge to edge 2-column grid like Facebook Marketplace
SliverGrid listingSliverGrid({
  required List<ListingCard> items,
  required void Function(ListingCard item) onTap,
}) {
  return SliverGrid(
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 3.w,
      mainAxisSpacing: 14.h,
      // square photo + 2 text lines
      childAspectRatio: 0.78,
    ),
    delegate: SliverChildBuilderDelegate(
      (context, i) =>
          ListingGridCard(item: items[i], onTap: () => onTap(items[i])),
      childCount: items.length,
    ),
  );
}

// empty / error message in the middle of a page
Widget marketEmptyState({
  required IconData icon,
  required String title,
  String? message,
  String? actionText,
  VoidCallback? onAction,
}) {
  return Center(
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 40.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(18.w),
            decoration: BoxDecoration(
              color: AppColors.primaryElement.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 36.sp, color: AppColors.primaryElement),
          ),
          SizedBox(height: 14.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          if (message != null) ...[
            SizedBox(height: 6.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.sp,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
          ],
          if (actionText != null && onAction != null) ...[
            SizedBox(height: 14.h),
            FilledButton(
              onPressed: onAction,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryElement,
              ),
              child: Text(actionText),
            ),
          ],
        ],
      ),
    ),
  );
}

// rounded chip in the row under "Marketplace" , exp : Sell , Filter , Toys
Widget marketChip({
  required String label,
  IconData? icon,
  bool selected = false,
  int? badge,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primaryElement.withValues(alpha: 0.12)
            : AppColors.primarySecondaryBackground,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 17.sp,
              color: selected
                  ? AppColors.primaryElement
                  : AppColors.primaryText,
            ),
            SizedBox(width: 5.w),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: selected
                  ? AppColors.primaryElement
                  : AppColors.primaryText,
            ),
          ),
          if (badge != null && badge > 0) ...[
            SizedBox(width: 5.w),
            CircleAvatar(
              radius: 8.r,
              backgroundColor: AppColors.primaryElement,
              child: Text(
                "$badge",
                style: TextStyle(fontSize: 10.sp, color: Colors.white),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

// ★ 4.5 (3) , or "No ratings yet"
Widget ratingSummary(ListingSeller seller, {double size = 13}) {
  if (seller.ratingAvg == null || seller.ratingCount == 0) {
    return Text(
      tr.noRatingsYet,
      style: TextStyle(
        fontSize: size.sp,
        color: AppColors.primarySecondaryElementText,
      ),
    );
  }
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(
        Icons.star_rounded,
        size: (size + 4).sp,
        color: const Color(0xFFFFB300),
      ),
      SizedBox(width: 2.w),
      Text(
        seller.ratingAvg!.toStringAsFixed(1),
        style: TextStyle(
          fontSize: size.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryText,
        ),
      ),
      Text(
        tr.ratingsCount(seller.ratingCount),
        style: TextStyle(
          fontSize: size.sp,
          color: AppColors.primarySecondaryElementText,
        ),
      ),
    ],
  );
}

// -------------------------------------------------------------------------
// Filter sheet : price range , condition , sort (category has its own chips)
// -------------------------------------------------------------------------

Future<ListingFilter?> showFilterSheet(
  BuildContext context,
  ListingFilter current,
) {
  return showModalBottomSheet<ListingFilter>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (context) => _FilterSheet(current: current),
  );
}

class _FilterSheet extends StatefulWidget {
  final ListingFilter current;
  const _FilterSheet({required this.current});

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late final TextEditingController _min;
  late final TextEditingController _max;
  String? _condition;
  late String _sort;
  String? _error;

  static String _num(double? v) => v == null
      ? ""
      : (v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString());

  @override
  void initState() {
    super.initState();
    _min = TextEditingController(text: _num(widget.current.minPrice));
    _max = TextEditingController(text: _num(widget.current.maxPrice));
    _condition = widget.current.condition;
    _sort = widget.current.sort;
  }

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  void _apply() {
    double? min = double.tryParse(_min.text.trim());
    double? max = double.tryParse(_max.text.trim());
    if (min != null && max != null && min > max) {
      setState(() => _error = tr.minMoreThanMax);
      return;
    }
    Navigator.of(context).pop(
      widget.current.copyWith(
        minPrice: min,
        clearMinPrice: min == null,
        maxPrice: max,
        clearMaxPrice: max == null,
        condition: _condition,
        clearCondition: _condition == null,
        sort: _sort,
      ),
    );
  }

  void _reset() {
    setState(() {
      _min.clear();
      _max.clear();
      _condition = null;
      _sort = "newest";
      _error = null;
    });
  }

  Widget _title(String text) => Padding(
    padding: EdgeInsets.only(top: 18.h, bottom: 8.h),
    child: Text(
      text,
      style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
    ),
  );

  Widget _priceField(TextEditingController c, String hint) => Expanded(
    child: TextField(
      controller: c,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
      ],
      decoration: InputDecoration(
        hintText: hint,
        prefixText: "RM ",
        isDense: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.r)),
      ),
      onChanged: (_) => setState(() => _error = null),
    ),
  );

  Widget _choice(String label, bool selected, VoidCallback onTap) => ChoiceChip(
    label: Text(label),
    selected: selected,
    onSelected: (_) => onTap(),
    selectedColor: AppColors.primaryElement.withValues(alpha: 0.15),
    labelStyle: TextStyle(
      color: selected ? AppColors.primaryElement : AppColors.primaryText,
      fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
    ),
    showCheckmark: false,
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20.w,
        12.h,
        20.w,
        16.h + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.primaryFourthElementText,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Text(
                tr.filters,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              TextButton(onPressed: _reset, child: Text(tr.reset)),
            ],
          ),
          _title(tr.priceRange),
          Row(
            children: [
              _priceField(_min, tr.min),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: const Text("–"),
              ),
              _priceField(_max, tr.max),
            ],
          ),
          if (_error != null)
            Padding(
              padding: EdgeInsets.only(top: 6.h),
              child: Text(
                _error!,
                style: TextStyle(
                  color: AppColors.primaryElementError,
                  fontSize: 12.sp,
                ),
              ),
            ),
          _title(tr.condition),
          Wrap(
            spacing: 8.w,
            children: [
              _choice(
                tr.any,
                _condition == null,
                () => setState(() => _condition = null),
              ),
              _choice(
                tr.conditionNew,
                _condition == "new",
                () => setState(() => _condition = "new"),
              ),
              _choice(
                tr.conditionUsed,
                _condition == "used",
                () => setState(() => _condition = "used"),
              ),
            ],
          ),
          _title(tr.sortBy),
          Wrap(
            spacing: 8.w,
            runSpacing: 4.h,
            children: [
              _choice(
                tr.newest,
                _sort == "newest",
                () => setState(() => _sort = "newest"),
              ),
              _choice(
                tr.priceLowHigh,
                _sort == "price_asc",
                () => setState(() => _sort = "price_asc"),
              ),
              _choice(
                tr.priceHighLow,
                _sort == "price_desc",
                () => setState(() => _sort = "price_desc"),
              ),
            ],
          ),
          SizedBox(height: 22.h),
          SizedBox(
            width: double.infinity,
            height: 46.h,
            child: FilledButton(
              onPressed: _apply,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryElement,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                tr.showResults,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------------------
// Rate seller sheet : 1-5 stars + optional comment , pops with (stars , comment)
// -------------------------------------------------------------------------

class SellerRatingInput {
  final int stars;
  final String comment;
  const SellerRatingInput(this.stars, this.comment);
}

Future<SellerRatingInput?> showRateSellerSheet(
  BuildContext context, {
  required String sellerName,
}) {
  return showModalBottomSheet<SellerRatingInput>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (context) => _RateSellerSheet(sellerName: sellerName),
  );
}

class _RateSellerSheet extends StatefulWidget {
  final String sellerName;
  const _RateSellerSheet({required this.sellerName});

  @override
  State<_RateSellerSheet> createState() => _RateSellerSheetState();
}

class _RateSellerSheetState extends State<_RateSellerSheet> {
  int _stars = 0;
  final TextEditingController _comment = TextEditingController();

  static List<String> get _labels => [
    "",
    tr.ratePoor,
    tr.rateFair,
    tr.rateGood,
    tr.rateVeryGood,
    tr.rateExcellent,
  ];

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20.w,
        20.h,
        20.w,
        16.h + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            tr.rateName(widget.sellerName),
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4.h),
          Text(
            tr.howWasBuying,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          SizedBox(height: 14.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int i = 1; i <= 5; i++)
                IconButton(
                  onPressed: () => setState(() => _stars = i),
                  icon: Icon(
                    i <= _stars
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    size: 38.sp,
                    color: const Color(0xFFFFB300),
                  ),
                ),
            ],
          ),
          SizedBox(
            height: 20.h,
            child: Text(
              _labels[_stars],
              style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: 8.h),
          TextField(
            controller: _comment,
            maxLength: 500,
            maxLines: 3,
            minLines: 2,
            decoration: InputDecoration(
              hintText: tr.addCommentOptional,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          SizedBox(
            width: double.infinity,
            height: 46.h,
            child: FilledButton(
              onPressed: _stars == 0
                  ? null
                  : () => Navigator.of(context)
                        .pop(SellerRatingInput(_stars, _comment.text.trim())),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryElement,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(tr.submitRating),
            ),
          ),
        ],
      ),
    );
  }
}

// yes / no dialog , exp : delete listing
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmText,
  bool destructive = true,
}) async {
  var result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(tr.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: TextButton.styleFrom(
            foregroundColor: destructive
                ? AppColors.primaryElementError
                : AppColors.primaryElement,
          ),
          child: Text(confirmText ?? tr.delete),
        ),
      ],
    ),
  );
  return result == true;
}

import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/price_format.dart';

// categories the backend accepts , in the order the form shows them
const List<String> expenseCategories = [
  'food',
  'vet',
  'grooming',
  'toys',
  'supplies',
  'insurance',
  'sitter',
  'other',
];
const List<String> incomeCategories = ['sale', 'sitter_pay', 'gift', 'other'];

List<String> categoriesFor(String kind) =>
    kind == 'income' ? incomeCategories : expenseCategories;

String categoryName(String category) => switch (category) {
  'food' => tr.expCatFood,
  'vet' => tr.expCatVet,
  'grooming' => tr.expCatGrooming,
  'toys' => tr.expCatToys,
  'supplies' => tr.expCatSupplies,
  'insurance' => tr.expCatInsurance,
  'sitter' => tr.expCatSitter,
  'sale' => tr.expCatSale,
  'sitter_pay' => tr.expCatSitterPay,
  'gift' => tr.expCatGift,
  _ => tr.expCatOther,
};

IconData categoryIcon(String category) => switch (category) {
  'food' => Icons.restaurant_outlined,
  'vet' => Icons.local_hospital_outlined,
  'grooming' => Icons.content_cut,
  'toys' => Icons.sports_baseball_outlined,
  'supplies' => Icons.shopping_bag_outlined,
  'insurance' => Icons.shield_outlined,
  'sitter' => Icons.pets,
  'sale' => Icons.sell_outlined,
  'sitter_pay' => Icons.payments_outlined,
  'gift' => Icons.card_giftcard,
  _ => Icons.more_horiz,
};

// +RM100 / -RM45.50 / RM0
String formatSignedRM(double value) {
  if (value == 0) return formatRM(0);
  return '${value > 0 ? '+' : '-'}${formatRM(value.abs())}';
}

// under a calendar day , must fit a narrow cell : +100 , -45.5 , +1.2k , 0
String formatCompact(double value) {
  if (value == 0) return '0';
  String sign = value > 0 ? '+' : '-';
  double v = value.abs();
  String text;
  if (v >= 1000000) {
    text = '${_trim(v / 1000000)}m';
  } else if (v >= 1000) {
    text = '${_trim(v / 1000)}k';
  } else {
    text = _trim(v);
  }
  return '$sign$text';
}

// 12 -> 12 , 12.5 -> 12.5 , 1.25 -> 1.3 (one decimal at most)
String _trim(double v) {
  String s = v.toStringAsFixed(v >= 100 ? 0 : 1);
  return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
}

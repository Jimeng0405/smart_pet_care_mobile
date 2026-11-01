import 'package:flutter/material.dart';

// Preferedsize widget gives you a height or space from the appbar downwards and we can put child in the given space
AppBar buildAppBar({String title = ""}) {
  return AppBar(
    centerTitle: true,

    title: Text(title),
    bottom: PreferredSize(
      preferredSize: Size.fromHeight(1),
      child: Container(height: 1.0, color: Colors.grey.withValues(alpha: 0.5)),
    ),
    elevation: 4,
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent, // Prevents tint overlay
  );
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showSncakBar(BuildContext context, String content) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(content),
      ),
    );
}

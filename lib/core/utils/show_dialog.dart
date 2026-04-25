import 'package:flutter/material.dart';

Future<void> showMyDialog(BuildContext context, Widget dialogContent) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return dialogContent;
    },
  );
}

import 'package:flutter/material.dart';
import 'package:todo_list/core/utils/show_focused_item.dart';
import 'package:todo_list/features/presentation%20/prayers/models/prayer_item.dart';
import 'package:todo_list/features/presentation%20/prayers/ui%20/prayer_card.dart';

Future<void> editPrayer(
  BuildContext context,
  BuildContext itemContext,
  PrayerItem item, {
  required Function(String) onSave,
}) async {
  showFocusedItem(
    context,
    itemContext,
    ColumnCard(
      cardKey: ValueKey(item.id),
      text: item.text,
      controller: TextEditingController(text: item.text),
      isDisabled: false,
      isAutofocused: true,
      onSubmitted: (value) {
        onSave(value);
        Navigator.pop(context);
      },
    ),
  );
}

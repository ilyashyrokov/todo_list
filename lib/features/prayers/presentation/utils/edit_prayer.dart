import 'package:flutter/material.dart';
import 'package:todo_list/core/utils/show_focused_item.dart';
import 'package:todo_list/features/prayers/domain/entities/prayer_item.dart';
import 'package:todo_list/features/prayers/presentation/widgets/prayer_card.dart';

Future<void> editPrayer(
  BuildContext context,
  BuildContext itemContext,
  PrayerItem item, {
  required Function(String) onSave,
}) async {
  final controller = TextEditingController(text: item.text);

  showFocusedItem(
    context,
    itemContext,
    onTapOutside: () {
      onSave(controller.text);
      Navigator.pop(context);
    },
    PrayerCard(
      cardKey: ValueKey(item.id),
      text: item.text,
      controller: controller,
      isDisabled: false,
      isAutofocused: true,
      onSubmitted: (value) {
        onSave(value);
        Navigator.pop(context);
      },
    ),
  );
}

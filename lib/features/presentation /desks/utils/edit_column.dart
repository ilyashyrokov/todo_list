import 'package:flutter/material.dart';
import 'package:todo_list/core/utils/show_focused_item.dart';
import 'package:todo_list/features/presentation%20/desks/models/desk_item.dart';
import 'package:todo_list/features/presentation%20/desks/ui/desk_card/desk_card.dart';

Future<void> editColumn(
  BuildContext context,
  BuildContext itemContext,
  DeskItem item, {
  required Function(String) onSave,
}) async {
  showFocusedItem(
    context,
    itemContext,
    DeskCard(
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

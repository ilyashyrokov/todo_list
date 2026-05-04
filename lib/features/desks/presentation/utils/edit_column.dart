import 'package:flutter/material.dart';
import 'package:todo_list/core/utils/show_focused_item.dart';
import 'package:todo_list/features/desks/domain/entities/desk_item.dart';
import 'package:todo_list/features/desks/presentation/widgets/desk_card/desk_card.dart';

Future<void> editColumn(
  BuildContext context,
  BuildContext itemContext,
  DeskItem item, {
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
    DeskCard(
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

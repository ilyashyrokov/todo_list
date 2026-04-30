import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:todo_list/core/router/app_router.gr.dart';
import 'package:todo_list/features/desks/domain/entities/desk_item.dart';
import 'package:todo_list/features/desks/domain/usecases/edit_column.dart';
import 'package:todo_list/features/desks/presentation/widgets/desk_card/desk_card.dart';

class DeskListItem extends StatefulWidget {
  final DeskItem item;
  final VoidCallback onDelete;
  final ValueChanged<String> onSubmitted;

  const DeskListItem({
    super.key,
    required this.item,
    required this.onDelete,
    required this.onSubmitted,
  });

  @override
  State<DeskListItem> createState() => _DeskListItemState();
}

class _DeskListItemState extends State<DeskListItem> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.item.text);
  }

  @override
  void didUpdateWidget(DeskListItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.item.text != oldWidget.item.text) {
      _controller.text = widget.item.text;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DeskCard(
      key: ValueKey(widget.item.id),
      cardKey: ValueKey(widget.item.id),
      text: widget.item.text,
      controller: _controller,
      isAutofocused: false,
      onTap: () {
        context.router.push(
          PrayersRoute(
            title: widget.item.text,
            deskId: widget.item.id,
          ),
        );
      },
      isDisabled: true,
      onDelete: widget.onDelete,
      onLongPress: () {
        editColumn(
          context,
          context,
          widget.item,
          onSave: widget.onSubmitted,
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:todo_list/features/prayers/domain/entities/prayer_item.dart';
import 'package:todo_list/features/prayers/presentation/utils/edit_prayer.dart';
import 'package:todo_list/features/prayers/presentation/widgets/prayer_card.dart';

class PrayerListItem extends StatefulWidget {
  final PrayerItem prayer;
  final VoidCallback onDelete;
  final ValueChanged<String> onSubmitted;

  const PrayerListItem({
    super.key,
    required this.prayer,
    required this.onDelete,
    required this.onSubmitted,
  });

  @override
  State<PrayerListItem> createState() => _PrayerListItemState();
}

class _PrayerListItemState extends State<PrayerListItem> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.prayer.text);
  }

  @override
  void didUpdateWidget(PrayerListItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.prayer.text != oldWidget.prayer.text) {
      _controller.text = widget.prayer.text;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PrayerCard(
      key: ValueKey(widget.prayer.id),
      text: widget.prayer.text,
      controller: _controller,
      isDisabled: true,
      isAutofocused: false,
      onDelete: widget.onDelete,
      onSubmitted: widget.onSubmitted,
      onLongPress: () {
        editPrayer(context, context, widget.prayer, onSave: widget.onSubmitted);
      },
    );
  }
}

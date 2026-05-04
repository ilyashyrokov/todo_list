import 'package:flutter/material.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_effects.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/utils/swipe_to_delete.dart';
import 'package:todo_list/features/prayers/presentation/widgets/prayer_statistics.dart';

class PrayerCard extends StatefulWidget {
  final String text;
  final String membersCount;
  final String completeCount;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final TextEditingController? controller;
  final bool isDisabled;
  final bool isAutofocused;
  final Key? cardKey;
  final VoidCallback? onDelete;
  final ValueChanged<String>? onSubmitted;

  const PrayerCard({
    super.key,
    required this.text,
    this.onTap,
    this.onLongPress,
    this.controller,
    required this.isDisabled,
    this.cardKey,
    this.onDelete,
    required this.isAutofocused,
    this.onSubmitted,
    this.membersCount = '99+',
    this.completeCount = '999+',
  });

  @override
  State<PrayerCard> createState() => _PrayerCardState();
}

class _PrayerCardState extends State<PrayerCard> {
  late TextEditingController _controller;

  @override
  void didUpdateWidget(covariant PrayerCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.text != oldWidget.text) {
      _controller.text = widget.text;
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
      if (_controller.text.isEmpty && widget.text.isNotEmpty) {
        _controller.text = widget.text;
      }
    } else {
      _controller = TextEditingController(text: widget.text);
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SwipeToDelete(
      onDelete: widget.onDelete,
      child: GestureDetector(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.gray100,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [AppEffects.shadow1],
          ),
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              Container(
                width: 24,
                height: 47,
                decoration: BoxDecoration(
                  color: AppColors.blueIndicator,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _controller,
                      autofocus: widget.isAutofocused,
                      textInputAction: TextInputAction.done,
                      onSubmitted: widget.onSubmitted,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      cursorColor: AppColors.error,
                      enabled: !widget.isDisabled,
                      style: AppTextStyles.headline1.copyWith(
                        color: AppColors.gray800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        ColumnStatistics(
                          label: 'Members',
                          count: widget.membersCount,
                        ),
                        const SizedBox(width: 12),
                        ColumnStatistics(
                          label: 'Complete',
                          count: widget.completeCount,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

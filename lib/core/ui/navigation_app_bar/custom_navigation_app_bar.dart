import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_list/core/theme/app_colors.dart';
import 'package:todo_list/core/theme/app_text_styles.dart';
import 'package:todo_list/core/utils/responsive.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  static const List<String> labels = [
    'My desk',
    'Users desks',
    'Followed',
  ];

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 20.h,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: AppColors.gray100,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildItem(
            index: 0,
            label: labels[0],
            iconPath: 'assets/icons/My desk.svg',
          ),
          _buildItem(
            index: 1,
            label: labels[1],
            iconPath: 'assets/icons/Users desks.svg',
          ),
          _buildItem(
            index: 2,
            label: labels[2],
            iconPath: 'assets/icons/Subscribers.svg',
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required int index,
    required String label,
    required String iconPath,
  }) {
    final isActive = currentIndex == index;
    final color = isActive ? AppColors.gray800 : AppColors.gray600;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            iconPath,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            width: 24.w,
            height: 24.h,
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: AppTextStyles.caption1.copyWith(
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/big_round_icon_button.dart';
import 'package:todo_list/core/utils/responsive.dart';
import 'package:todo_list/features/presentation%20/desks/ui/modal/column_modal.dart';
import 'package:todo_list/features/presentation%20/desks/utils/show_dialog.dart';

class MyDesk extends StatelessWidget {
  const MyDesk({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Container(
              width: double.infinity,
              height: 388.h,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/Mask group.png'),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 24.h),
                child: ListView.builder(
                  itemBuilder: (context, index) => Container(),
                  itemCount: 0,
                ),
              ),
            ),
          ],
        ),
        Positioned(
          bottom: 0.h,
          right: 0.w,
          child: BigRoundIconButton(
            onPressed: () => showMyDialog(
              context,
              ColumnModal(
                title: 'New prayer',
                hintText: 'Enter titile of prayer',
                buttonText: 'Add',
                onPressed: () {},
              ),
            ),
            iconPath: 'assets/icons/Plus.svg',
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/big_round_icon_button.dart';
import 'package:todo_list/core/utils/responsive.dart';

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
                      image: AssetImage('assets/images/Mask group.png')
                  )
              ),
            ),
          ],
        ),
        // FloatingActionButton
        Positioned(
          bottom: 0.h,
          right: 0.w,
          child: BigRoundIconButton(onPressed: () {  }, iconPath: 'assets/icons/Plus.svg',),
        ),
      ],
    );
  }
}
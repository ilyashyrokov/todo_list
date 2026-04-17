import 'package:flutter/material.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/big_round_icon_button.dart';
import 'package:todo_list/core/utils/responsive.dart';
import 'package:todo_list/features/presentation%20/desks/ui/desk_card/desk_card.dart';
import 'package:todo_list/features/presentation%20/desks/ui/modal/column_modal.dart';
import 'package:todo_list/features/presentation%20/desks/utils/show_dialog.dart';

class MyDesk extends StatefulWidget {
  const MyDesk({super.key});

  @override
  _MyDeskState createState() => _MyDeskState();
}

class _MyDeskState extends State<MyDesk> {
  List<String> deskCards = [];
  TextEditingController controller = TextEditingController();

  void addDeskCard(String text) {
    setState(() {
      deskCards.add(text);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 24.h),
                itemCount: deskCards.length,
                itemBuilder: (context, index) {
                  return DeskCard(
                    text: deskCards[index],
                  );
                }, separatorBuilder: (context, index) {
                return Divider(
                  thickness: 0,
                  color: Colors.transparent,
                  height: 12.h,
                );
              },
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
                hintText: 'Enter title of prayer',
                buttonText: 'Add',
                onPressed: () {
                  String prayerText = controller.text.isNotEmpty ? controller.text : 'Prayer ${deskCards.length + 1}';
                  addDeskCard(prayerText);
                  Navigator.of(context).pop();
                  controller.clear();
                },
                controller: controller,
              ),
            ),
            iconPath: 'assets/icons/Plus.svg',
          ),
        ),
      ],
    );
  }
}
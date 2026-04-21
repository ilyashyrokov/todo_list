import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/big_round_icon_button.dart';
import 'package:todo_list/features/presentation%20/auth/provider/auth_provider.dart';
import 'package:todo_list/features/presentation%20/desks/models/desk_item.dart';
import 'package:todo_list/features/presentation%20/desks/ui/desk_card/desk_card.dart';
import 'package:todo_list/features/presentation%20/desks/ui/modal/column_modal.dart';
import 'package:todo_list/features/presentation%20/desks/utils/show_dialog.dart';
import 'package:todo_list/features/presentation%20/desks/repositories/desk_repository.dart';


class MyDesk extends StatefulWidget {
  const MyDesk({super.key});

  @override
  _MyDeskState createState() => _MyDeskState();
}

class _MyDeskState extends State<MyDesk> {
  List<DeskItem> deskCards = [];
  final TextEditingController modalController = TextEditingController();
  final DeskStorage _storage = DeskStorage();

  @override
  void initState() {
    super.initState();
    _loadDesks();
  }

  Future<void> _loadDesks() async {
    final authProvider = context.read<AuthProvider>();
    final email = authProvider.userEmail;
    if (email != null) {
      final desks = await _storage.loadDesks(email);
      setState(() {
        deskCards = desks;
      });
    }
  }

  Future<void> _saveDesks() async {
    final email = context.read<AuthProvider>().userEmail;
    if (email != null) {
      await _storage.saveDesks(email, deskCards);
    }
  }

  void addDeskCard(String text) {
    setState(() {
      deskCards.add(DeskItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        text: text,
      ));
    });
    _saveDesks();
  }

  void deleteDeskCard(String id) {
    setState(() {
      deskCards.removeWhere((item) => item.id == id);
    });
    _saveDesks();
  }

  @override
  void dispose() {
    modalController.dispose();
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
              height: 388,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/Mask group.png'),
                ),
              ),
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),
                itemCount: deskCards.length,
                itemBuilder: (context, index) {
                  final item = deskCards[index];

                  return DeskCard(
                    key: ValueKey(item.id),
                    cardKey: ValueKey(item.id),
                    text: item.text,
                    controller: TextEditingController(text: item.text),
                    disabled: true,
                    onDelete: () => deleteDeskCard(item.id),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(height: 12),
              ),
            ),
          ],
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: BigRoundIconButton(
            onPressed: () => showMyDialog(
              context,
              ColumnModal(
                title: 'New prayer',
                hintText: 'Enter title of prayer',
                buttonText: 'Add',
                onPressed: () {
                  String prayerText = modalController.text.isNotEmpty
                      ? modalController.text
                      : 'Prayer ${deskCards.length + 1}';
                  addDeskCard(prayerText);
                  Navigator.of(context).pop();
                  modalController.clear();
                },
                controller: modalController,
              ),
            ),
            iconPath: 'assets/icons/Plus.svg',
          ),
        ),
      ],
    );
  }
}

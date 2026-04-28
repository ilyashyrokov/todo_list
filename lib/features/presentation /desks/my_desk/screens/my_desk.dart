import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/add_icon_button.dart';
import 'package:todo_list/core/ui/empty_screen_flag/empty_screen_flag.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';
import 'package:todo_list/core/ui/modal/column_modal.dart';
import 'package:todo_list/core/utils/show_dialog.dart';
import 'package:todo_list/features/presentation%20/auth/provider/auth_provider.dart';
import 'package:todo_list/features/presentation%20/desks/providers/my_desk_provider.dart';
import 'package:todo_list/features/presentation%20/desks/ui/desk_card/desk_card.dart';
import 'package:todo_list/features/presentation%20/desks/utils/edit_column.dart';
import 'package:todo_list/features/presentation%20/prayers/screens/prayer_screen.dart';

class MyDesk extends StatefulWidget {
  const MyDesk({super.key});

  @override
  State<MyDesk> createState() => _MyDeskState();
}

class _MyDeskState extends State<MyDesk> {
  final TextEditingController modalController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadDesks());
  }

  Future<void> _loadDesks() async {
    final authProvider = context.read<AuthProvider>();
    final email = authProvider.userEmail;
    if (email != null) {
      context.read<DeskProvider>().loadDesks(email);
    }
  }

  void updateDeskCard(String id, String newText) {
    final email = context.read<AuthProvider>().userEmail;
    if (email != null) {
      context.read<DeskProvider>().updateDesk(email, id, newText);
    }
  }

  void addDeskCard(String text) {
    final email = context.read<AuthProvider>().userEmail;
    if (email != null) {
      context.read<DeskProvider>().addDesk(email, text);
    }
  }

  void deleteDeskCard(String id) {
    final email = context.read<AuthProvider>().userEmail;
    if (email != null) {
      context.read<DeskProvider>().deleteDesk(email, id);
    }
  }

  @override
  void dispose() {
    modalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deskProvider = context.watch<DeskProvider>();
    final deskCards = deskProvider.desks;

    return Scaffold(
      body: deskProvider.isLoading
          ? const Center(
              child: RotatingLoader(
                assetPath: 'assets/icons/Loading large dark.svg',
                size: 40,
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  if (deskCards.isEmpty)
                    EmptyScreenFlag(label: "You haven't created any column.")
                  else
                    Container(
                      clipBehavior: Clip.antiAlias,
                      constraints: const BoxConstraints(
                        maxWidth: double.infinity,
                        maxHeight: 388,
                      ),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(24),
                        ),
                        image: DecorationImage(
                          alignment: Alignment.topCenter,
                          fit: BoxFit.fitWidth,
                          image: AssetImage('assets/images/Mask group.png'),
                        ),
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 26,
                          vertical: 24,
                        ),
                        itemCount: deskCards.length,
                        itemBuilder: (context, index) {
                          final item = deskCards[index];

                          return Builder(
                            builder: (itemContext) {
                              return DeskCard(
                                key: ValueKey(item.id),
                                cardKey: ValueKey(item.id),
                                text: item.text,
                                isAutofocused: false,
                                controller: TextEditingController(
                                  text: item.text,
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PrayersScreen(
                                        title: item.text,
                                        deskKey: ValueKey(item.id),
                                      ),
                                    ),
                                  );
                                },
                                isDisabled: true,
                                onDelete: () => deleteDeskCard(item.id),
                                onLongPress: () {
                                  editColumn(
                                    context,
                                    itemContext,
                                    item,
                                    onSave: (newText) =>
                                        updateDeskCard(item.id, newText),
                                  );
                                },
                              );
                            },
                          );
                        },
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 12),
                      ),
                    ),
                ],
              ),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: AddIconButton(
        onPressed: () => showMyDialog(
          context,
          ColumnModal(
            title: 'New Column',
            hintText: 'Enter title of column',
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
      ),
    );
  }
}

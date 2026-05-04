import 'package:flutter/material.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/add_icon_button.dart';
import 'package:todo_list/core/ui/empty_screen_flag/empty_screen_flag.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';
import 'package:todo_list/core/ui/modal/column_modal.dart';
import 'package:todo_list/core/utils/show_dialog.dart';
import 'package:todo_list/features/auth/presentation/provider/auth_provider.dart';
import 'package:todo_list/features/desks/presentation/providers/my_desk_provider.dart';
import 'package:todo_list/features/desks/presentation/widgets/desk_card/desk_list_item.dart';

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
    final authProvider = StateProvider.read<AuthProvider>(context);
    final email = authProvider.userEmail;
    if (email != null) {
      StateProvider.read<DeskProvider>(context).loadDesks(email);
    }
  }

  void updateDeskCard(String id, String newText) {
    final email = StateProvider.read<AuthProvider>(context).userEmail;
    if (email != null) {
      StateProvider.read<DeskProvider>(context).updateDesk(email, id, newText);
    }
  }

  void addDeskCard(String text) {
    final email = StateProvider.read<AuthProvider>(context).userEmail;
    if (email != null) {
      StateProvider.read<DeskProvider>(context).addDesk(email, text);
    }
  }

  void deleteDeskCard(String id) {
    final email = StateProvider.read<AuthProvider>(context).userEmail;
    if (email != null) {
      StateProvider.read<DeskProvider>(context).deleteDesk(email, id);
    }
  }

  @override
  void dispose() {
    modalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deskProvider = StateProvider.watch<DeskProvider>(context);
    final deskCards = deskProvider.desks;

    return Scaffold(
      body: deskProvider.isLoading
          ? const Center(
              child: RotatingLoader(
                assetPath: 'assets/icons/Loading large dark.svg',
                size: 40,
              ),
            )
          : deskCards.isEmpty
              ? const EmptyScreenFlag(
                  label: "You haven't created any column.",
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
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
                            return DeskListItem(
                              item: item,
                              onDelete: () => deleteDeskCard(item.id),
                              onSubmitted: (newText) =>
                                  updateDeskCard(item.id, newText),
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
              String deskTitle = modalController.text.isNotEmpty
                  ? modalController.text
                  : 'Column ${deskCards.length + 1}';
              addDeskCard(deskTitle);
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

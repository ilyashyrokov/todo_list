import 'package:flutter/material.dart';
import 'package:todo_list/core/state_management/app_state_provider.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/ui/app_bar/back_app_bar.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/add_icon_button.dart';
import 'package:todo_list/core/ui/empty_screen_flag/empty_screen_flag.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';
import 'package:todo_list/core/ui/modal/column_modal.dart';
import 'package:todo_list/core/utils/show_dialog.dart';
import 'package:todo_list/features/auth/presentation/provider/auth_provider.dart';
import 'package:todo_list/features/prayers/presentation/providers/prayer_provider.dart';
import 'package:todo_list/features/prayers/presentation/widgets/prayer_list_item.dart';

class PrayersScreen extends StatefulWidget {
  final String title;
  final String deskId;

  const PrayersScreen({super.key, required this.title, required this.deskId});

  @override
  State<PrayersScreen> createState() => _PrayersScreenState();
}

class _PrayersScreenState extends State<PrayersScreen> {
  final TextEditingController modalController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadPrayers();
    });
  }

  @override
  void dispose() {
    modalController.dispose();
    super.dispose();
  }

  Future<void> _loadPrayers() async {
    final email = StateProvider.read<AuthProvider>(context).userEmail;
    if (email != null) {
      StateProvider.read<PrayerProvider>(
        context,
      ).loadPrayers(email, widget.deskId);
    }
  }

  void _updatePrayer(String id, String newText) {
    final email = StateProvider.read<AuthProvider>(context).userEmail;
    if (email != null) {
      StateProvider.read<PrayerProvider>(
        context,
      ).updatePrayer(email, widget.deskId, id, newText);
    }
  }

  void _deletePrayer(String id) {
    final email = StateProvider.read<AuthProvider>(context).userEmail;
    if (email != null) {
      StateProvider.read<PrayerProvider>(
        context,
      ).deletePrayer(email, widget.deskId, id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final prayerProvider = StateProvider.watch<PrayerProvider>(context);

    return Scaffold(
      appBar: BackAppBar(
        title: widget.title,
        onPressed: () => Navigator.pop(context),
      ),
      body: Center(
        child: Padding(
          padding: AppValues.screenPadding,
          child: Builder(
            builder: (context) {
              if (prayerProvider.isLoading) {
                return const Center(
                  child: RotatingLoader(
                    assetPath: 'assets/icons/Loading large dark.svg',
                    size: 40,
                  ),
                );
              }

              if (prayerProvider.prayers.isEmpty) {
                return EmptyScreenFlag(
                  label: "You haven't created any prayers.",
                  distance: 46,
                );
              }

              return ListView.separated(
                itemCount: prayerProvider.prayers.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final prayer = prayerProvider.prayers[index];
                  return PrayerListItem(
                    prayer: prayer,
                    onDelete: () => _deletePrayer(prayer.id),
                    onSubmitted: (newText) => _updatePrayer(prayer.id, newText),
                  );
                },
              );
            },
          ),
        ),
      ),
      floatingActionButton: AddIconButton(
        onPressed: () {
          final pProvider = StateProvider.read<PrayerProvider>(context);
          final aProvider = StateProvider.read<AuthProvider>(context);

          showMyDialog(
            context,
            ColumnModal(
              title: 'New prayer',
              hintText: 'Enter title of prayer',
              buttonText: 'Add',
              onPressed: () {
                if (modalController.text.isNotEmpty) {
                  final email = aProvider.userEmail;
                  if (email != null) {
                    pProvider.addPrayer(
                      email,
                      modalController.text,
                      widget.deskId,
                    );
                  }
                  modalController.clear();
                  Navigator.of(context).pop();
                }
              },
              controller: modalController,
            ),
          );
        },
      ),
    );
  }
}

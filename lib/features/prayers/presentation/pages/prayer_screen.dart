import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/core/theme/app_values.dart';
import 'package:todo_list/core/ui/app_bar/back_app_bar.dart';
import 'package:todo_list/core/ui/buttons/icon_buttons/add_icon_button.dart';
import 'package:todo_list/core/ui/empty_screen_flag/empty_screen_flag.dart';
import 'package:todo_list/core/ui/loaders/rotating_loader.dart';
import 'package:todo_list/core/ui/modal/column_modal.dart';
import 'package:todo_list/core/utils/show_dialog.dart';
import 'package:todo_list/features/auth/presentation/provider/auth_provider.dart';
import 'package:todo_list/features/prayers/domain/usecases/edit_prayer.dart';
import 'package:todo_list/features/prayers/presentation/providers/prayer_provider.dart';
import 'package:todo_list/features/prayers/presentation/widgets/prayer_card.dart';

class PrayersScreen extends StatefulWidget {
  final String title;
  final Key deskKey;

  const PrayersScreen({super.key, required this.title, required this.deskKey});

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
    final email = context.read<AuthProvider>().userEmail;
    if (email != null) {
      context.read<PrayerProvider>().loadPrayers(email, widget.deskKey);
    }
  }

  void _updatePrayer(String id, String newText) {
    final email = context.read<AuthProvider>().userEmail;
    if (email != null) {
      context.read<PrayerProvider>().updatePrayer(
        email,
        widget.deskKey,
        id,
        newText,
      );
    }
  }

  void _deletePrayer(String id) {
    final email = context.read<AuthProvider>().userEmail;
    if (email != null) {
      context.read<PrayerProvider>().deletePrayer(email, widget.deskKey, id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackAppBar(
        title: widget.title,
        onPressed: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: AppValues.screenPadding,
        child: Consumer<PrayerProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const Center(
                child: RotatingLoader(
                  assetPath: 'assets/icons/Loading large dark.svg',
                  size: 40,
                ),
              );
            }

            if (provider.prayers.isEmpty) {
              return const EmptyScreenFlag(
                label: "You haven't created any prayers.",
              );
            }

            return ListView.separated(
              itemCount: provider.prayers.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final prayer = provider.prayers[index];

                return Builder(
                  builder: (itemContext) {
                    return ColumnCard(
                      key: ValueKey(prayer.id),
                      text: prayer.text,
                      controller: TextEditingController(text: prayer.text),
                      isDisabled: true,
                      isAutofocused: false,
                      onDelete: () => _deletePrayer(prayer.id),
                      onSubmitted: (newText) =>
                          _updatePrayer(prayer.id, newText),
                      onLongPress: () {
                        editPrayer(
                          context,
                          itemContext,
                          prayer,
                          onSave: (newText) =>
                              _updatePrayer(prayer.id, newText),
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: AddIconButton(
        onPressed: () {
          final prayerProvider = context.read<PrayerProvider>();
          final authProvider = context.read<AuthProvider>();

          showMyDialog(
            context,
            MultiProvider(
              providers: [
                ChangeNotifierProvider.value(value: prayerProvider),
                ChangeNotifierProvider.value(value: authProvider),
              ],
              child: ColumnModal(
                title: 'New prayer',
                hintText: 'Enter title of prayer',
                buttonText: 'Add',
                onPressed: () {
                  if (modalController.text.isNotEmpty) {
                    final email = authProvider.userEmail;
                    if (email != null) {
                      prayerProvider.addPrayer(
                        email,
                        modalController.text,
                        widget.deskKey,
                      );
                    }
                    modalController.clear();
                    Navigator.of(context).pop();
                  }
                },
                controller: modalController,
              ),
            ),
          );
        },
      ),
    );
  }
}

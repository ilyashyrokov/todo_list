import '../entities/prayer_item.dart';

abstract class PrayerRepository {
  Future<void> savePrayers(String email, String deskId, List<PrayerItem> prayers);
  Future<List<PrayerItem>> loadPrayers(String email, String deskId);
}

import 'package:expense_tracker/database/app_database.dart';
import 'package:expense_tracker/features/settings/models/settings_model.dart';

class SettingsRepository {
  static const String _settingsKey = 'user_preferences';

  Future<SettingsModel> getSettings() async {
    final data = AppDatabase.settings.get(_settingsKey);

    if (data == null) {
      return const SettingsModel();
    }

    return SettingsModel(
      isDarkMode: data['isDarkMode'] as bool? ?? false,
      currency: data['currency'] as String? ?? 'NGN',
      notificationsEnabled: data['notificationsEnabled'] as bool? ?? true,
    );
  }

  Future<void> saveSettings(SettingsModel settings) async {
    await AppDatabase.settings.put(_settingsKey, {
      'isDarkMode': settings.isDarkMode,
      'currency': settings.currency,
      'notificationsEnabled': settings.notificationsEnabled,
    });
  }
}

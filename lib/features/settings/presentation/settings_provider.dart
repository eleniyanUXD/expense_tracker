import 'package:flutter/material.dart';
import 'package:expense_tracker/features/settings/data/settings_repository.dart';
import 'package:expense_tracker/features/settings/models/settings_model.dart';

class SettingsProvider extends ChangeNotifier {
  final SettingsRepository _settingsRepository;

  SettingsProvider(this._settingsRepository);

  SettingsModel _settings = const SettingsModel();

  SettingsModel get settings => _settings;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadSettings() async {
    _isLoading = true;
    notifyListeners();

    try {
      _settings = await _settingsRepository.getSettings();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateDarkMode(bool value) async {
    _settings = _settings.copyWith(isDarkMode: value);
    notifyListeners();
    await _settingsRepository.saveSettings(_settings);
  }

  Future<void> updateCurrency(String value) async {
    _settings = _settings.copyWith(currency: value);
    notifyListeners();
    await _settingsRepository.saveSettings(_settings);
  }

  Future<void> updateNotifications(bool value) async {
    _settings = _settings.copyWith(notificationsEnabled: value);
    notifyListeners();
    await _settingsRepository.saveSettings(_settings);
  }
}

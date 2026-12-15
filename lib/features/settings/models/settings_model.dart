class SettingsModel {
  final bool isDarkMode;
  final String currency;
  final bool notificationsEnabled;

  const SettingsModel({
    this.isDarkMode = false,
    this.currency = 'NGN',
    this.notificationsEnabled = true,
  });

  SettingsModel copyWith({
    bool? isDarkMode,
    String? currency,
    bool? notificationsEnabled,
  }) {
    return SettingsModel(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      currency: currency ?? this.currency,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

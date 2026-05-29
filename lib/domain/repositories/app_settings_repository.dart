import 'package:timecard_nfc/domain/states/settings.dart';

abstract class AppSettingsRepository {
  AppSettingsRepository({required this.settings});

  final Settings settings;

  Future<void> updateMode(Settings settings);
}

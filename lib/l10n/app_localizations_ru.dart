// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get settings => 'Настройки';

  @override
  String get settingsSections => 'Разделы настроек';

  @override
  String get general => 'Общие';

  @override
  String get applicationSystem => 'Приложение и система';

  @override
  String get language => 'Язык';

  @override
  String get interfaceLanguage => 'Язык интерфейса';

  @override
  String get generatedContentLanguage => 'Язык генерации';

  @override
  String get speechRecognitionLanguage => 'Язык распознавания речи';

  @override
  String get automatic => 'Автоматически';

  @override
  String get languageSupportPending =>
      'Выбор будет применён после подключения языковой поддержки.';

  @override
  String get saving => 'Сохранение…';

  @override
  String get saveError => 'Не удалось сохранить. Попробуйте ещё раз.';
}

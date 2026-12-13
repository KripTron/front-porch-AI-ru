// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settings => 'Settings';

  @override
  String get settingsSections => 'Settings sections';

  @override
  String get general => 'General';

  @override
  String get applicationSystem => 'Application & System';

  @override
  String get language => 'Language';

  @override
  String get interfaceLanguage => 'Interface language';

  @override
  String get generatedContentLanguage => 'Generated content language';

  @override
  String get speechRecognitionLanguage => 'Speech recognition language';

  @override
  String get automatic => 'Automatic';

  @override
  String get languageSupportPending =>
      'This choice will apply when language support is available.';

  @override
  String get saving => 'Saving…';

  @override
  String get saveError => 'Could not save. Please try again.';
}

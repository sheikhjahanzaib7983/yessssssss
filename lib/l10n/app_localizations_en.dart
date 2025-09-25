// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Phone Number Generator';

  @override
  String get generateNumbers => 'Generate Numbers';

  @override
  String get avoidDuplicates => 'Avoid Duplicates';

  @override
  String get country => 'Country';

  @override
  String get numberOfPhonesToGenerate => 'Number of phones to generate';

  @override
  String get results => 'Results';

  @override
  String get noNumbersGenerated => 'No numbers generated yet.';

  @override
  String get clearResults => 'Clear Results';

  @override
  String get export => 'Export';

  @override
  String get exportAs => 'Export As';

  @override
  String get statistics => 'Statistics';

  @override
  String get totalGenerated => 'Total Generated';

  @override
  String get validNumbers => 'Valid Numbers';

  @override
  String get successRate => 'Success Rate';

  @override
  String get uniqueCountries => 'Unique Countries';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get disclaimer =>
      'Please Note: Generated phone numbers are not suitable for OTP verification. This app is not affiliated with WhatsApp and respects users\' privacy. Please use responsibly.';
}

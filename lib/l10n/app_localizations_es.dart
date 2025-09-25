// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Generador de Números de Teléfono';

  @override
  String get generateNumbers => 'Generar Números';

  @override
  String get avoidDuplicates => 'Evitar Duplicados';

  @override
  String get country => 'País';

  @override
  String get numberOfPhonesToGenerate => 'Número de teléfonos a generar';

  @override
  String get results => 'Resultados';

  @override
  String get noNumbersGenerated => 'Aún no se han generado números.';

  @override
  String get clearResults => 'Limpiar Resultados';

  @override
  String get export => 'Exportar';

  @override
  String get exportAs => 'Exportar como';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get totalGenerated => 'Total Generado';

  @override
  String get validNumbers => 'Números Válidos';

  @override
  String get successRate => 'Tasa de Éxito';

  @override
  String get uniqueCountries => 'Países Únicos';

  @override
  String get copiedToClipboard => 'Copiado al portapapeles';

  @override
  String get disclaimer =>
      'Tenga en cuenta: Los números de teléfono generados no son adecuados para la verificación de OTP. Esta aplicación no está afiliada a WhatsApp y respeta la privacidad de los usuarios. Por favor, úselo de manera responsable.';
}

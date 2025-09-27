import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:country_picker/country_picker.dart';
import 'package:myapp/l10n/app_localizations.dart';
import 'package:myapp/providers/app_provider.dart';
import 'package:myapp/widgets/gradient_button.dart';
import 'package:myapp/theme.dart';

class GeneratorSettings extends StatefulWidget {
  const GeneratorSettings({super.key});

  @override
  State<GeneratorSettings> createState() => _GeneratorSettingsState();
}

class _GeneratorSettingsState extends State<GeneratorSettings> {
  final _countController = TextEditingController(text: '10');
  bool _noDuplicates = true;

  @override
  void dispose() {
    _countController.dispose();
    super.dispose();
  }

  void _showCountryPicker(BuildContext context) {
    showCountryPicker(
      context: context,
      onSelect: (Country country) {
        Provider.of<AppProvider>(context, listen: false).setCountry(country);
      },
      countryListTheme: CountryListThemeData(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        textStyle: TextStyle(color: Theme.of(context).colorScheme.onSurface),
        inputDecoration: InputDecoration(
          labelText: 'Search',
          hintText: 'Start typing to search',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary.withAlpha(51),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    final appLocalizations = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: isDarkMode
              ? [const Color(0xFF161B22), backgroundDark.withAlpha(204)]
              : [Colors.white, backgroundLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withAlpha(102)
                : Colors.grey.withAlpha(38),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(
          color: isDarkMode
              ? textSecondary.withAlpha(51)
              : Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildCountrySelector(
            context,
            appProvider.selectedCountry,
            appLocalizations,
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _countController,
            keyboardType: TextInputType.number,
            style: appTextTheme.bodyMedium,
            decoration: InputDecoration(
              labelText: appLocalizations.numberOfPhonesToGenerate,
              labelStyle: appTextTheme.bodyMedium?.copyWith(
                color: textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: Text(
              appLocalizations.avoidDuplicates,
              style: appTextTheme.bodyMedium,
            ),
            value: _noDuplicates,
            onChanged: (value) => setState(() => _noDuplicates = value),
            activeThumbColor: accentColor,
            secondary: const Icon(
              Icons.control_point_duplicate,
              color: textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          GradientButton(
            onPressed: appProvider.isLoading
                ? () {}
                : () {
                    final count = int.tryParse(_countController.text) ?? 10;
                    appProvider.generateNumbers(count, _noDuplicates);
                  },
            text: appProvider.isLoading
                ? 'Generating...'
                : appLocalizations.generateNumbers,
          ),
        ],
      ),
    );
  }

  Widget _buildCountrySelector(
    BuildContext context,
    Country selectedCountry,
    AppLocalizations appLocalizations,
  ) {
    return InkWell(
      onTap: () => _showCountryPicker(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: appLocalizations.country,
          labelStyle: appTextTheme.bodyMedium?.copyWith(color: textSecondary),
        ),
        child: Row(
          children: [
            Text(
              selectedCountry.flagEmoji,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(selectedCountry.name, style: appTextTheme.bodyMedium),
            ),
            const Icon(Icons.arrow_drop_down, color: textSecondary),
          ],
        ),
      ),
    );
  }
}

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_saver/file_saver.dart';
import 'package:myapp/l10n/app_localizations.dart';
import 'package:myapp/providers/app_provider.dart';
import 'package:flutter/services.dart';
import 'package:myapp/theme.dart';

class ResultsDisplay extends StatelessWidget {
  const ResultsDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    final appLocalizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(appLocalizations.results, style: appTextTheme.titleLarge),
            ValueListenableBuilder<List<String>>(
              valueListenable: appProvider.generatedNumbers,
              builder: (context, numbers, child) {
                if (numbers.isEmpty) return const SizedBox.shrink();
                return Row(
                  children: [
                    TextButton.icon(
                      icon: const Icon(Icons.download, size: 18),
                      label: Text(appLocalizations.export),
                      onPressed: () => _showExportDialog(context, appProvider),
                      style: TextButton.styleFrom(
                        foregroundColor: textSecondary,
                      ),
                    ),
                    TextButton.icon(
                      icon: const Icon(Icons.clear_all, size: 18),
                      label: Text(appLocalizations.clearResults),
                      onPressed: appProvider.clearResults,
                      style: TextButton.styleFrom(
                        foregroundColor: textSecondary,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildResultsContent(context, appProvider, appLocalizations),
      ],
    );
  }

  Widget _buildResultsContent(
    BuildContext context,
    AppProvider appProvider,
    AppLocalizations appLocalizations,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(32.0),
              child: CircularProgressIndicator(color: accentColor),
            ),
          );
        }

        return ValueListenableBuilder<List<String>>(
          valueListenable: provider.generatedNumbers,
          builder: (context, numbers, child) {
            if (numbers.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50.0),
                  child: Text(
                    appLocalizations.noNumbersGenerated,
                    style: appTextTheme.bodyMedium?.copyWith(
                      color: textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: isDarkMode ? const Color(0xFF1A202C) : Colors.white,
                border: Border.all(
                  color: isDarkMode
                      ? textSecondary.withAlpha(51)
                      : Colors.grey.shade200,
                  width: 1,
                ),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: numbers.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  color: isDarkMode
                      ? textSecondary.withAlpha(26)
                      : Colors.grey.shade200,
                ),
                itemBuilder: (context, index) {
                  final number = numbers[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: accentColor.withAlpha(26),
                      child: Text(
                        '${index + 1}',
                        style: appTextTheme.bodyMedium?.copyWith(
                          color: accentColor,
                        ),
                      ),
                    ),
                    title: Text(number, style: appTextTheme.bodyMedium),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.copy,
                        size: 20,
                        color: textSecondary,
                      ),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: number));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(appLocalizations.copiedToClipboard),
                            backgroundColor: accentColor,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  void _showExportDialog(BuildContext context, AppProvider appProvider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.exportAs),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.contact_page),
                title: const Text('VCF (Contacts)'),
                onTap: () {
                  _exportAsVCF(context, appProvider.generatedNumbers.value);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.description),
                title: const Text('CSV'),
                onTap: () {
                  _exportAsCSV(context, appProvider.generatedNumbers.value);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.text_fields),
                title: const Text('TXT'),
                onTap: () {
                  _exportAsTXT(context, appProvider.generatedNumbers.value);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.code),
                title: const Text('JSON'),
                onTap: () {
                  _exportAsJSON(context, appProvider.generatedNumbers.value);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _exportAsVCF(BuildContext context, List<String> numbers) async {
    String vcfContent = '';
    for (int i = 0; i < numbers.length; i++) {
      vcfContent += 'BEGIN:VCARD\n';
      vcfContent += 'VERSION:3.0\n';
      vcfContent += 'FN:Generated Number ${i + 1}\n';
      vcfContent += 'TEL;TYPE=CELL:${numbers[i]}\n';
      vcfContent += 'END:VCARD\n';
    }
    await FileSaver.instance.saveFile(
      name: 'generated_numbers',
      bytes: utf8.encode(vcfContent),
      fileExtension: 'vcf',
      mimeType: MimeType.other,
    );
  }

  void _exportAsCSV(BuildContext context, List<String> numbers) async {
    String csvContent = 'Number\n';
    for (String number in numbers) {
      csvContent += '$number\n';
    }
    await FileSaver.instance.saveFile(
      name: 'generated_numbers',
      bytes: utf8.encode(csvContent),
      fileExtension: 'csv',
      mimeType: MimeType.csv,
    );
  }

  void _exportAsTXT(BuildContext context, List<String> numbers) async {
    String txtContent = numbers.join('\n');
    await FileSaver.instance.saveFile(
      name: 'generated_numbers',
      bytes: utf8.encode(txtContent),
      fileExtension: 'txt',
      mimeType: MimeType.text,
    );
  }

  void _exportAsJSON(BuildContext context, List<String> numbers) async {
    String jsonContent = jsonEncode({'numbers': numbers});
    await FileSaver.instance.saveFile(
      name: 'generated_numbers',
      bytes: utf8.encode(jsonContent),
      fileExtension: 'json',
      mimeType: MimeType.json,
    );
  }
}

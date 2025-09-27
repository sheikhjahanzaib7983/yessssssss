import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/l10n/app_localizations.dart';
import 'package:myapp/providers/app_provider.dart';
import 'package:myapp/theme.dart';

class StatisticsDashboard extends StatelessWidget {
  const StatisticsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _buildStatCard(
              context,
              appLocalizations.totalGenerated,
              appProvider.totalGenerated.toString(),
            ),
            _buildStatCard(
              context,
              appLocalizations.validNumbers,
              appProvider.validCount.toString(),
            ),
            _buildStatCard(
              context,
              appLocalizations.uniqueCountries,
              appProvider.countriesUsedCount.toString(),
            ),
            _buildStatCard(
              context,
              appLocalizations.successRate,
              '${appProvider.successRate.toStringAsFixed(0)}%',
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: isDarkMode
              ? [const Color(0xFF161B22), backgroundDark]
              : [Colors.white, backgroundLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withAlpha(102)
                : Colors.grey.withAlpha(51),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isDarkMode
              ? textSecondary.withAlpha(51)
              : Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [secondaryGradientStart, secondaryGradientEnd],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).createShader(bounds),
              child: Text(
                value,
                style: appTextTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors
                      .white, // Color must be white for ShaderMask to work
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: appTextTheme.bodySmall?.copyWith(color: textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

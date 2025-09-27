import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryGradientStart, primaryGradientEnd],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: AppBar(
            title: Text(
              'About',
              style: appTextTheme.titleLarge?.copyWith(color: Colors.white),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => context.pop(),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Image.asset('assets/icon/icon.png', width: 120, height: 120)
                  .animate()
                  .fade(duration: 600.ms)
                  .scale(delay: 300.ms, curve: Curves.easeOutBack),
              const SizedBox(height: 24),
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [primaryGradientStart, primaryGradientEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(bounds),
                child: Text(
                  'Phone Number Generator',
                  style: appTextTheme.displayLarge?.copyWith(
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ).animate().slideY(
                duration: 700.ms,
                begin: 0.5,
                end: 0,
                curve: Curves.easeInOut,
              ),
              const SizedBox(height: 40),
              _buildInfoCard(context),
              const SizedBox(height: 24),
              _buildFirebaseInfoCard(context),
              const SizedBox(height: 24),
              _buildFeaturesCard(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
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
        children: [
          _buildInfoRow(
            context,
            'Purpose',
            'Development, educational, business, or personal use.',
          ),
          const Divider(height: 24),
          _buildInfoRow(context, 'Developed by', 'Jahanzaib Abid'),
          const Divider(height: 24),
          _buildInfoRow(context, 'Company', 'Sheikh Sons Entrepreneur'),
          const Divider(height: 24),
          _buildInfoRow(context, 'Email', 'jzsheikhg@gmail.com'),
        ],
      ),
    ).animate().fadeIn(delay: 900.ms, duration: 500.ms);
  }

  Widget _buildFirebaseInfoCard(BuildContext context) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Testing with Firebase',
            style: appTextTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'For developers testing phone authentication with Firebase, this app provides valid phone numbers from countries that do not require an OTP. This allows you to test your app’s user interface and experience without the need for a physical SIM card. Firebase offers test phone numbers for this purpose. You can add them in the Firebase console under Authentication > Sign-in method > Phone.',
            style: appTextTheme.bodyMedium,
          ),
        ],
      ),
    ).animate().fadeIn(delay: 1100.ms, duration: 500.ms);
  }

  Widget _buildFeaturesCard(BuildContext context) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Powerful Features',
            style: appTextTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _buildFeatureItem(
            context,
            Icons.phone_android,
            'Huge Random Phone Numbers',
            'Generate thousands of unfiltered phone numbers from any country and refine them to suit your needs.',
          ),
          const Divider(height: 24),
          _buildFeatureItem(
            context,
            Icons.filter_alt,
            'Filtered Contact Generator',
            'Generate thousands of filtered phone numbers from any country and export with confidence.',
          ),
          const SizedBox(height: 16),
          Text(
            'Additional Features',
            style: appTextTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _buildFeatureItem(
            context,
            Icons.import_export,
            'Export and Backup WA Contacts',
            'Separate WhatsApp contacts from your device\'s contact storage and save them as a file for backup.',
          ),
          const Divider(height: 24),
          _buildFeatureItem(
            context,
            Icons.contacts,
            'Manage Device Contacts',
            'Export and backup all contacts in various file formats (CSV, TXT, JSON, VCF), merge multiple VCF files, delete all contacts with one click, and convert VCF to CSV, TXT, or JSON.',
          ),
        ],
      ),
    ).animate().fadeIn(delay: 1300.ms, duration: 500.ms);
  }

  Widget _buildFeatureItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: accentColor, size: 28),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: appTextTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: appTextTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(BuildContext context, String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: appTextTheme.bodyMedium?.copyWith(color: textSecondary),
        ),
        Flexible(
          child: Text(
            value,
            style: appTextTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}

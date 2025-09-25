
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/providers/theme_provider.dart';
import 'package:myapp/providers/locale_provider.dart';
import 'package:myapp/providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 150.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('⚙️ Settings'),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.green],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                _buildGeneralSettings(context),
                _buildGenerationPreferences(context),
                _buildNotifications(context),
                _buildAccountSecurity(context),
                _buildSupportLegal(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context,
      {required String title, required List<Widget> children}) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildGeneralSettings(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localeProvider = Provider.of<LocaleProvider>(context);

    return _buildCard(
      context,
      title: 'General Settings',
      children: [
        SwitchListTile(
          title: const Text('Dark Mode'),
          value: themeProvider.themeMode == ThemeMode.dark,
          onChanged: (value) {
            themeProvider.toggleTheme();
          },
          secondary: const Icon(Icons.brightness_4_outlined),
        ),
        ListTile(
          leading: const Icon(Icons.language_outlined),
          title: const Text('Language'),
          trailing: DropdownButton<Locale>(
            value: localeProvider.locale,
            onChanged: (Locale? newLocale) {
              if (newLocale != null) {
                localeProvider.setLocale(newLocale);
              }
            },
            items: const [
              DropdownMenuItem(value: Locale('en'), child: Text('English')),
              DropdownMenuItem(value: Locale('ur'), child: Text('Urdu')),
              DropdownMenuItem(value: Locale('hi'), child: Text('Hindi')),
              DropdownMenuItem(value: Locale('ar'), child: Text('Arabic')),
            ],
          ),
        ),
        // Add country preference here
      ],
    );
  }

  Widget _buildGenerationPreferences(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return _buildCard(
      context,
      title: 'Generation Preferences',
      children: [
        SwitchListTile(
          title: const Text('Safe Mode'),
          value: settingsProvider.safeMode,
          onChanged: (value) {
            settingsProvider.setSafeMode(value);
          },
          secondary: const Icon(Icons.shield_outlined),
        ),
        ListTile(
          leading: const Icon(Icons.format_list_numbered),
          title: const Text('Default Quantity'),
          trailing: DropdownButton<int>(
            value: settingsProvider.defaultQuantity,
            onChanged: (int? newValue) {
              if (newValue != null) {
                settingsProvider.setDefaultQuantity(newValue);
              }
            },
            items: [1, 10, 50, 100, 500, 1000]
                .map((e) => DropdownMenuItem(value: e, child: Text(e.toString())))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildNotifications(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return _buildCard(
      context,
      title: 'Notifications',
      children: [
        SwitchListTile(
          title: const Text('Export Ready'),
          value: settingsProvider.exportNotification,
          onChanged: (value) {
            settingsProvider.setExportNotification(value);
          },
          secondary: const Icon(Icons.notifications_outlined),
        ),
      ],
    );
  }

  Widget _buildAccountSecurity(BuildContext context) {
    return _buildCard(
      context,
      title: 'Account & Security',
      children: [
        // This can be expanded with more settings in the future
        ListTile(
          leading: const Icon(Icons.security_outlined),
          title: const Text('Security Settings'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            // Navigate to a dedicated security screen
          },
        ),
      ],
    );
  }

    Widget _buildSupportLegal(BuildContext context) {
    return _buildCard(
      context,
      title: 'Support & Legal',
      children: [
        ListTile(
          leading: const Icon(Icons.support_agent_outlined),
          title: const Text('Contact Support'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/contact-support'),
        ),
        ListTile(
          leading: const Icon(Icons.quiz_outlined),
          title: const Text('FAQ'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/faq'),
        ),
        const Divider(),
        ListTile(
          title: const Text('Privacy Policy'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/legal/privacy_policy'),
        ),
        ListTile(
          title: const Text('Terms of Service'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/legal/terms_of_service'),
        ),
        ListTile(
          title: const Text('Acceptable Use Policy'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/legal/acceptable_use_policy'),
        ),
        ListTile(
          title: const Text('Cookie Policy'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/legal/cookie_policy'),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LegalMenuScreen extends StatelessWidget {
  const LegalMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Legal')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Privacy Policy'),
            onTap: () {
              context.go('/legal/privacy_policy');
            },
          ),
          ListTile(
            leading: const Icon(Icons.gavel_outlined),
            title: const Text('Terms of Service'),
            onTap: () {
              context.go('/legal/terms_of_service');
            },
          ),
          ListTile(
            leading: const Icon(Icons.rule_folder_outlined),
            title: const Text('Acceptable Use Policy'),
            onTap: () {
              context.go('/legal/acceptable_use_policy');
            },
          ),
          ListTile(
            leading: const Icon(Icons.cookie_outlined),
            title: const Text('Cookie Policy'),
            onTap: () {
              context.go('/legal/cookie_policy');
            },
          ),
        ],
      ),
    );
  }
}

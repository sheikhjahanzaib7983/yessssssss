
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/theme.dart';

class LegalScreen extends StatelessWidget {
  final String page;

  const LegalScreen({super.key, required this.page});

  Future<String> _loadMarkdown() async {
    return await rootBundle.loadString('assets/legal/$page.md');
  }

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
              _getTitle(page),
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
      body: FutureBuilder<String>(
        future: _loadMarkdown(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading document'));
          }
          return Markdown(
            data: snapshot.data ?? '',
            padding: const EdgeInsets.all(16.0),
          );
        },
      ),
    );
  }

  String _getTitle(String page) {
    switch (page) {
      case 'privacy_policy':
        return 'Privacy Policy';
      case 'terms_of_service':
        return 'Terms of Service';
      case 'acceptable_use_policy':
        return 'Acceptable Use Policy';
      case 'cookie_policy':
        return 'Cookie Policy';
      default:
        return 'Legal';
    }
  }
}

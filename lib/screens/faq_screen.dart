import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/theme.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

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
              'FAQ',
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
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          ExpansionTile(
            title: Text('How do I generate phone numbers?'),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'On the main screen, select a country, specify the quantity, and tap the \'Generate Numbers\' button.',
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: Text('What is Safe Mode?'),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Safe Mode ensures that the generated numbers are not associated with real individuals, protecting privacy and complying with legal standards.',
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: Text('How can I export the generated numbers?'),
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'After generating numbers, an \'Export\' button will appear. You can export the list as a CSV or PDF file.',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/screens/generator_screen.dart';
import 'package:myapp/screens/splash_screen.dart';
import 'package:myapp/screens/onboarding_screen.dart';
import 'package:myapp/screens/legal_screen.dart';
import 'package:myapp/screens/legal_menu_screen.dart';
import 'package:myapp/screens/about_screen.dart';
import 'package:myapp/screens/settings_screen.dart';
import 'package:myapp/screens/contact_support_screen.dart';
import 'package:myapp/screens/faq_screen.dart';
import 'package:myapp/widgets/scaffold_with_nav_bar.dart';
import 'package:myapp/screens/contacts_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter getRouter(bool showOnboarding) {
  return GoRouter(
    initialLocation: showOnboarding ? '/' : '/generator',
    navigatorKey: _rootNavigatorKey,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/generator',
                builder: (context, state) => const GeneratorScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/contacts',
                builder: (context, state) => const ContactsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
                routes: [
                  GoRoute(
                    path: 'about',
                    builder: (context, state) => const AboutScreen(),
                  ),
                  GoRoute(
                    path: 'contact-support',
                    builder: (context, state) => const ContactSupportScreen(),
                  ),
                  GoRoute(
                    path: 'faq',
                    builder: (context, state) => const FaqScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/legal',
                builder: (context, state) => const LegalMenuScreen(),
                routes: [
                  GoRoute(
                    path: ':page',
                    builder: (context, state) {
                      final page = state.pathParameters['page'];
                      return LegalScreen(page: page ?? 'privacy_policy');
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

import 'package:go_router/go_router.dart';
import 'package:yes_no_app/features/chat/presentation/screens/screens.dart';

final appRouter = GoRouter(
  routes: <RouteBase>[
    // Home screen (Chat screen without id)
    GoRoute(path: '/', redirect: (_, __) => '/chat/home'),

    // Chat screen
    GoRoute(
      path: '/chat/:id',
      name: ChatScreen.routeName,
      builder: (context, state) {
        return ChatScreen(id: state.pathParameters['id'] ?? 'unknown');
      },
    ),

    // AI dashboard screen
    GoRoute(
      path: '/dashboard',
      name: DashboardScreen.routeName,
      builder: (context, state) {
        return DashboardScreen();
      },
    ),

    // App settings
    GoRoute(
      path: '/settings',
      name: SettingsScreen.routeName,
      builder: (context, state) => const SettingsScreen(),
      routes: [
        // Profile settings
        GoRoute(
          path: 'profile',
          name: ProfileSettingsScreen.routeName,
          builder: (context, state) => ProfileSettingsScreen(),
        ),
        // Profile settings
        GoRoute(
          path: 'ai_instructions',
          name: AiInstructionsSettingsScreen.routeName,
          builder: (context, state) => AiInstructionsSettingsScreen(),
        ),
        // Theme settings
        GoRoute(
          path: 'theme',
          name: ThemeSettingsScreen.routeName,
          builder: (context, state) => ThemeSettingsScreen(),
        ),

        // Application about screen
        GoRoute(
          path: 'about',
          name: AppAboutSettingsScreen.routeName,
          builder: (context, state) => AppAboutSettingsScreen(),
          routes: [
            GoRoute(
              path: 'licenses',
              name: AppLicensesSettingsScreen.routeName,
              builder: (context, state) => AppLicensesSettingsScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

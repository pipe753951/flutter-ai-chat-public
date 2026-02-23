import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:provider/provider.dart';
import 'package:yes_no_app/config/router/app_router.dart';

import 'features/chat/presentation/providers/providers.dart';

void main() async {
  // Load environment variables
  await dotenv.load(fileName: '.env');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            routerConfig: appRouter,
            title: 'Yes No App',
            debugShowCheckedModeBanner: false,
            theme: themeProvider.appTheme.generatedMaterialTheme,
          );
        },
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';

import 'package:yes_no_app/features/shared/infrastructure/services/services.dart';
import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

import 'package:yes_no_app/features/chat/domain/entities/entities.dart';
import 'package:yes_no_app/features/chat/presentation/providers/providers.dart';
import 'package:yes_no_app/features/chat/presentation/widgets/widgets.dart';

class ThemeSettingsScreen extends StatelessWidget {
  static const String routeName = 'settings_theme';

  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    // Context [MediaQueryData] for calculating bodySize.
    final MediaQueryData mediaQuery = MediaQuery.of(context);

    // Scaffold body size (screen height - OS notifications bar - AppBar size).
    final double bodySize =
        mediaQuery.size.height - mediaQuery.viewPadding.top - 56;

    return Scaffold(
      appBar: AppBar(
        title: Text('Tema'),
        systemOverlayStyle: SystemUiOverlayStyle(
          systemNavigationBarColor: colorScheme.surfaceContainer,
        ),
      ),
      body: SizedBox.expand(
        child: Stack(
          children: [
            _ChatPreview(),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 300,
              child: Container(color: Colors.white),
            ),
            Positioned(
              // bodySize - (Chat preview size - border radius)
              height: bodySize - 268,

              bottom: 0,
              left: 0,
              right: 0,
              child: Material(
                borderRadius: BorderRadius.vertical(
                  top: const Radius.circular(32),
                ),
                color: colorScheme.surfaceContainer,
                child: _ColorSchemeSelector(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final String? chatBackgroundImage =
        themeProvider.appTheme.chatTheme.backgroundImage;

    return SizedBox(
      width: double.infinity,
      height: 300,

      child: Stack(
        children: [
          // Background Image preview
          if (chatBackgroundImage != null)
            Image.file(
              File(themeProvider.appTheme.chatTheme.backgroundImage!),
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),

          // Chat preview
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BubbleMessage(
                  message: TextMessage(
                    fromWho: FromWho.me,
                    text: 'Estos son los colores de la aplicación.',
                    dateTime: DateTime.now(),
                  ),
                ),
                BubbleMessage(
                  message: TextMessage(
                    fromWho: FromWho.other,
                    text: 'Puedes cambiar el fondo y los colores aquí abajo.',
                    dateTime: DateTime.now(),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 40,
            right: 14,
            child: _ChatScreenBackgroundSelector(),
          ),
        ],
      ),
    );
  }
}

class _ChatScreenBackgroundSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final themeProvider = context.watch<ThemeProvider>();

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colorScheme.surface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        spacing: 8,
        children: [
          IconButton(
            onPressed: () {
              themeProvider.changeChatScreenImage(PhotoImageSource.gallery);
            },
            icon: Icon(Icons.photo_album_rounded),
          ),
          IconButton(
            onPressed: () {
              themeProvider.changeChatScreenImage(PhotoImageSource.camera);
            },
            icon: Icon(Icons.camera_alt_rounded),
          ),
          IconButton.outlined(
            onPressed: () {
              themeProvider.removeChatScreenImage();
            },
            color: colorScheme.error,
            icon: Icon(Icons.delete),
          ),
        ],
      ),
    );
  }
}

class _ColorSchemeSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          DisplaySmallText(text: 'Colores'),
          _ColorSchemeSelectorList(),
        ],
      ),
    );
  }
}

class _ColorSchemeSelectorList extends StatefulWidget {
  @override
  State<_ColorSchemeSelectorList> createState() =>
      _ColorSchemeSelectorListState();
}

class _ColorSchemeSelectorListState extends State<_ColorSchemeSelectorList> {
  final List<AppTheme> appThemesList = [];
  bool isAppThemesLoaded = false;

  late int currentColorSchemeIndex;

  @override
  void initState() {
    super.initState();

    // Load seed colors.
    final themeProvider = context.read<ThemeProvider>();
    loadThemes(themeProvider);
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> loadThemes(ThemeProvider themeProvider) async {
    if (isAppThemesLoaded) return;

    await Future.delayed(const Duration(seconds: 2));

    final appThemes = await themeProvider.getAllThemes();

    // Prevent updating state if state was disposed.
    if (!mounted) return;
    setState(() {
      appThemesList.addAll(appThemes);
      currentColorSchemeIndex = themeProvider.currentIndex;
      isAppThemesLoaded = true;
    });
  }

  void _selectTheme(BuildContext context, AppTheme selectedTheme) {
    // Get provider
    final themeProvider = context.read<ThemeProvider>();

    themeProvider.toggleAppTheme(selectedTheme);

    setState(() {
      // Set current index
      currentColorSchemeIndex = selectedTheme.selectedColorIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    if (!isAppThemesLoaded) {
      return Container(
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          color: colorScheme.surface,
        ),
        child: Center(child: CircularProgressIndicator(year2023: false)),
      );
    }

    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: colorScheme.surface,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          direction: Axis.horizontal,
          alignment: WrapAlignment.spaceAround,
          spacing: 8,
          runSpacing: 8,
          children: appThemesList.map((AppTheme appTheme) {
            final ThemeData materialTheme = appTheme.generatedMaterialTheme;
            final ColorScheme colorScheme = materialTheme.colorScheme;

            return ColorSchemeBox(
              selected: appTheme.selectedColorIndex == currentColorSchemeIndex,
              colorScheme: colorScheme,
              onSelect: () => _selectTheme(context, appTheme),
            );
          }).toList(),
        ),
      ),
    );
  }
}

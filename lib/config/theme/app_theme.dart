import 'package:flutter/material.dart';

// const Color _customColor = Color(0xFF7946C9);
const Color _customContainerColor = Color(0xFF7946C9);
const Color _customColor = Color(0XFF7DAAD1);

const List<Color> colorThemes = [
  _customColor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.red,
];

// Application theme.
class AppTheme {
  /// Selected app color (for customization)
  final int selectedColorIndex;

  /// Generated theme (to avoid multiple theme generation)
  late ThemeData _generatedMaterialTheme;
  ThemeData get generatedMaterialTheme => _generatedMaterialTheme;

  /// Application [ChatTheme]
  late ChatTheme _chatTheme;
  ChatTheme get chatTheme => _chatTheme;

  /// Application [ChatTheme] without background (destined for remove backgrounds on CopyWith)
  late ChatTheme _chatThemeWithoutBackground;
  ChatTheme get chatThemeWithoutBackground => _chatThemeWithoutBackground;

  AppTheme({this.selectedColorIndex = 0, ChatTheme? newChatTheme}) {
    assert(
      selectedColorIndex >= 0 && selectedColorIndex <= (colorThemes.length - 1),
      'Colors must be between 0 and ${colorThemes.length - 1}. Current color: $selectedColorIndex',
    );

    // Generate app theme
    _generatedMaterialTheme = generateMaterialTheme();

    initChatTheme(newChatTheme);
  }

  /// Copy [AppTheme] with new properties
  AppTheme copyWith({int? selectedColor, ChatTheme? chatTheme}) => AppTheme(
    selectedColorIndex: selectedColor ?? selectedColorIndex,
    newChatTheme: chatTheme ?? this.chatTheme,
  );

  void initChatTheme([ChatTheme? newChatTheme]) {
    _chatThemeWithoutBackground = ChatTheme(
      backgroundColor:
          newChatTheme?.backgroundColor ??
          _generatedMaterialTheme.colorScheme.surface,
    );

    // If not new chatTheme found, set default ChatTheme settings.
    if (newChatTheme == null) {
      _chatTheme = _chatThemeWithoutBackground;
      return;
    }
    // If a new theme was indicated, set it to theme.
    else {
      _chatTheme = newChatTheme;
    }
  }

  /// Generate Material theme, we strongly recommend use [generatedMaterialTheme] instead.
  ThemeData generateMaterialTheme() {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      // Theme base
      brightness: Brightness.dark,
      seedColor: colorThemes[selectedColorIndex],
    );

    return ThemeData(
      colorScheme: colorScheme.copyWith(
        // Theme customization
        primary: colorThemes[selectedColorIndex],

        // Containers (for bubble messages)
        primaryContainer: (selectedColorIndex == 0)
            ? _customContainerColor
            : colorThemes[selectedColorIndex],
        onPrimaryContainer: (selectedColorIndex == 0)
            ? Colors.white
            : colorScheme.onPrimary,

        secondaryContainer: Color(0xFF252E3D),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
      )
      // brightness: Brightness.dark
    );
  }
}

/// Application ChatTheme
class ChatTheme {
  const ChatTheme({required this.backgroundColor, this.backgroundImage});

  final Color backgroundColor;
  final String? backgroundImage;

  ChatTheme copyWith({String? backgroundImage, Color? backgroundColor}) =>
      ChatTheme(
        backgroundImage: backgroundImage ?? this.backgroundImage,
        backgroundColor: backgroundColor ?? this.backgroundColor,
      );
}

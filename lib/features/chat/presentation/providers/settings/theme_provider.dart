import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:yes_no_app/config/theme/app_theme.dart';

import 'package:yes_no_app/features/shared/infrastructure/services/services.dart';

/// Theme config provider
class ThemeProvider extends ChangeNotifier {
  ThemeProvider() {
    toggleAppThemeByColorIndex(0);
  }

  /// Services
  // Camera/Gallery service
  final CameraGalleryService cameraGalleryService =
      ImagePickerCameraGalleryService();

  /// Application default color themes
  final List<Color> appColorsList = colorThemes;

  /// Application theme config
  AppTheme _appTheme = AppTheme();
  AppTheme get appTheme => _appTheme;

  /// Current application color index.
  late int _currentIndex;
  int get currentIndex => _currentIndex;

  /// Toggle [AppTheme].
  void toggleAppTheme(AppTheme newAppTheme) {
    // Set current index.
    _currentIndex = newAppTheme.selectedColorIndex;

    // Update theme
    _appTheme = newAppTheme;

    notifyListeners();
    setSystemChrome();
  }

  /// Toggle [AppTheme] by color index from [colorThemes] seed.
  void toggleAppThemeByColorIndex(int selectedColorIndex) {
    // Set current index.
    _currentIndex = selectedColorIndex;

    // Update theme
    _appTheme = _appTheme.copyWith(selectedColor: selectedColorIndex);

    notifyListeners();
    setSystemChrome();
  }

  Future<void> changeChatScreenImage(PhotoImageSource source) async {
    late final String? imageLocation;

    // Request source for a image.
    switch (source) {
      case PhotoImageSource.camera:
        imageLocation = await cameraGalleryService.takePhotoFromCamera();
        break;
      case PhotoImageSource.gallery:
        imageLocation = await cameraGalleryService.selectImageFromGallery();
        break;
    }

    // Stop function is image wasn't returned.
    if (imageLocation == null) return;

    // Set background
    final currentChatTheme = _appTheme.chatTheme;
    _appTheme = _appTheme.copyWith(
      chatTheme: currentChatTheme.copyWith(backgroundImage: imageLocation),
    );

    notifyListeners();
  }

  void removeChatScreenImage() {
    _appTheme = _appTheme.copyWith(
      chatTheme: _appTheme.chatThemeWithoutBackground,
    );

    notifyListeners();
  }

  /// Generate a full list of themes
  Future<List<AppTheme>> getAllThemes() async {
    List<AppTheme> appThemes = [];

    for (int index = 0; index < colorThemes.length; index++) {
      appThemes.add(AppTheme(selectedColorIndex: index));
    }

    return appThemes;
  }

  /// Set system chrome colors
  void setSystemChrome() {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        systemNavigationBarColor:
            _appTheme.generatedMaterialTheme.colorScheme.surface,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  }
}

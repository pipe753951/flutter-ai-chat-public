import 'package:flutter/material.dart';

class CustomListDropdownFormField<T> extends StatelessWidget {
  final T? initialValue;
  final T? initialSelection;
  final List<DropdownMenuEntry<T>> dropdownMenuEntries;

  const CustomListDropdownFormField({
    super.key,
    this.initialValue,
    this.initialSelection,
    required this.dropdownMenuEntries,
  });

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final MenuStyle menuStyle = MenuStyle(
      padding: WidgetStatePropertyAll(const EdgeInsets.all(0)),
      shadowColor: WidgetStatePropertyAll(Colors.transparent),
      maximumSize: WidgetStatePropertyAll(
        Size(screenSize.width - 32, double.infinity),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );

    final InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerHigh,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    );

    return DropdownMenuFormField(
      initialSelection: initialSelection,
      dropdownMenuEntries: dropdownMenuEntries,

      width: double.infinity,

      inputDecorationTheme: inputDecorationTheme,
      menuStyle: menuStyle,
    );
  }
}

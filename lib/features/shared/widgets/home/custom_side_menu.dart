import 'package:flutter/material.dart';

/// Custom Application Side Menu, made to resolve [NavigationDrawer] rendering problems.
class CustomSideMenu extends StatelessWidget {
  /// [CustomSideMenu] Children.
  final List<Widget> children;

  /// [CustomSideMenu] Footer.
  final Widget? header;

  /// [CustomSideMenu] Footer.
  final Widget? footer;

  const CustomSideMenu({
    super.key,
    required this.children,

    this.header,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        child: Column(
          children: [
            // Load header
            if (header != null) header!,
      
            // Load items
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
      
            // Load footer
            if (footer != null) footer!,
          ],
        ),
      ),
    );
  }
}

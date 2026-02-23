import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yes_no_app/config/menu/menu_items.dart';
import 'package:yes_no_app/config/router/app_router.dart';

import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

import 'package:yes_no_app/features/chat/presentation/screens/screens.dart';

/// Application Side Menu, made with [CustomSideMenu].
class SideMenu extends StatefulWidget {
  /// Scaffold key, used for close drawer.
  final GlobalKey<ScaffoldState> scaffoldKey;

  const SideMenu({super.key, required this.scaffoldKey});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  static const menuItems = applicationNavigaionMenuItems;

  void navigate(String link) {
    // Prevent navigation if current location is the same that is going to.
    if (appRouter.state.matchedLocation == link) return;

    // Push to location
    context.push(link);

    widget.scaffoldKey.currentState?.closeDrawer();
  }

  @override
  Widget build(BuildContext context) {
    return CustomSideMenu(
      header: _SideMenuSearchBar(),
      children: [
        ...menuItems.map(
          (MenuItem item) => CustomSideMenuItem(
            label: item.title,
            icon: item.icon,
            selected: appRouter.state.matchedLocation == item.link,
            onTap: () => navigate(item.link),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Divider(thickness: 3, radius: BorderRadius.circular(3)),
        ),

        // TODO: Optimized testing items
      ],
    );
  }
}

/// [CustomSideMenu] search bar.
class _SideMenuSearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Container(
        color: colorScheme.surfaceContainerLow,
        height: 90,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            spacing: 8,
            children: [
              GestureDetector(
                onTap: () {
                  context.pushNamed(SettingsScreen.routeName);
                },
                child: CircleAvatar(backgroundColor: colorScheme.primary),
              ),
              Expanded(
                child: Container(
                  // width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    spacing: 0,
                    children: [
                      IconButton(
                        icon: Icon(Icons.search_rounded),
                        onPressed: () {},
                      ),
                      Expanded(
                        child: TransparentTextFormField(
                          hintText: 'Buscar...',
                          padding: EdgeInsets.only(right: 10),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

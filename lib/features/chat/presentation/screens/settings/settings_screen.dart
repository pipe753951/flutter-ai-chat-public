import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';
import 'package:yes_no_app/features/chat/presentation/screens/screens.dart';

class SettingsScreen extends StatelessWidget {
  static const String routeName = 'settings_screen';

  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: colorScheme.surface,
          systemNavigationBarColor: colorScheme.surface,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              _AccountPreview(),
              _UserSettings(),
              _AppSettings(),
              _LastOptions(),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountPreview extends StatelessWidget {
  const _AccountPreview();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      child: Column(
        spacing: 10,
        children: [
          SizedBox.square(
            dimension: 100,
            child: CircleAvatar(
              child: Icon(Icons.account_circle_rounded, size: 80),
            ),
          ),
          DisplaySmallText(text: 'Usuario', padding: EdgeInsets.zero),
          Row(
            spacing: 4,
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomBadge(label: 'Pro'),
              CustomBadge(label: '30d', icon: Icons.timer_outlined),
            ],
          ),
        ],
      ),
    );
  }
}

class _UserSettings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomList(
      children: [
        CustomListItem(
          label: 'Perfíl',
          icon: Icons.account_circle,
          trailing: Icon(Icons.arrow_forward_ios_rounded),
          onTap: () => context.pushNamed(ProfileSettingsScreen.routeName),
        ),
      ],
    );
  }
}

class _AppSettings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomList(
      children: [
        CustomListItem(
          label: 'Instrucciones personalizadas',
          icon: Icons.manage_accounts_rounded,
          trailing: Icon(Icons.arrow_forward_ios_rounded),
          onTap: () =>
              context.pushNamed(AiInstructionsSettingsScreen.routeName),
        ),
        CustomListItem(
          label: 'Tema',
          icon: Icons.palette_rounded,
          trailing: Icon(Icons.arrow_forward_ios_rounded),
          onTap: () => context.pushNamed(ThemeSettingsScreen.routeName),
        ),
      ],
    );
  }
}

class _LastOptions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return CustomList(
      children: [
        CustomListItem(
          label: 'Cerrar sesión',
          icon: Icons.exit_to_app_rounded,
          trailing: Icon(Icons.arrow_forward_ios_rounded),

          itemsColor: colorScheme.error,
          onTap: () {},
        ),

        CustomListItem(
          label: 'Acerca de',
          icon: Icons.info_outline_rounded,
          trailing: Icon(Icons.arrow_forward_ios_rounded),
          onTap: () => context.pushNamed(AppAboutSettingsScreen.routeName),
        ),
      ],
    );
  }
}

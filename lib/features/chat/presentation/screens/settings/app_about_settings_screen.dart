import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

import 'package:yes_no_app/features/chat/presentation/screens/screens.dart';
import 'package:yes_no_app/features/chat/presentation/widgets/settings/settings_scaffold.dart';

class AppAboutSettingsScreen extends StatelessWidget {
  static const String routeName = 'settings_app_about';

  const AppAboutSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsScaffold(
      title: 'Acerca de',
      body: [_AppDetails(), _AppLicenceButton()],
    );
  }
}

class _AppDetails extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomList(
      children: [
        CustomListItem(
          label: 'Versión:',
          trailing: Text('0.1 Alpha'),
          icon: Icons.apps_rounded,
        ),
        CustomListItem(
          label: 'Desarrollador:',
          icon: Icons.code_rounded,
          trailing: Text('Chat Inc.'),
        ),
        CustomListItem(
          label: 'Contacto:',
          icon: Icons.phone_rounded,
          trailing: Text('contact@chat.example.org'),
        ),
      ],
    );
  }
}

class _AppLicenceButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomList(
      children: [
        CustomListItem(
          label: 'Licencias',
          icon: Icons.book_rounded,
          trailing: Icon(Icons.arrow_forward_ios_rounded),
          onTap: () => context.pushNamed(AppLicensesSettingsScreen.routeName),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:yes_no_app/features/chat/presentation/widgets/widgets.dart';
import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

class ProfileSettingsScreen extends StatelessWidget {
  static const String routeName = 'settings_profile';

  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsScaffold(
      title: 'Perfíl',
      body: [
        HeadlineMediumText(text: 'Nombre'),
        CustomListFormRow(
          children: [
            CustomListTextFormField(label: 'Primer nombre'),
            CustomListTextFormField(label: 'Segundo nombre'),
          ],
        ),
        CustomListFormRow(
          children: [
            CustomListTextFormField(label: 'Primer apellido'),
            CustomListTextFormField(label: 'Segundo apellido'),
          ],
        ),

        CustomListTextFormField(
          label: 'Correo electrónico',
          prefixIcon: Icons.email_rounded,
        ),
      ],
    );
  }
}

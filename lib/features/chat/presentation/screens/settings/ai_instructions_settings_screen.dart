import 'package:flutter/material.dart';
import 'package:yes_no_app/features/chat/presentation/widgets/widgets.dart';
import 'package:yes_no_app/features/shared/widgets/shared_widgets.dart';

enum AiStyle { aiDefault, professional, friendly, honest, extravagant, nerd }

class AiInstructionsSettingsScreen extends StatelessWidget {
  static const String routeName = 'settings_ai_instructions';

  const AiInstructionsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsScaffold(
      title: 'Instrucciones IA',
      body: [_AiStyleOptions(), _AiCustomInstructionsField()],
    );
  }
}

class _AiStyleOptions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HeadlineMediumText(text: 'Estilo'),

        CustomListDropdownFormField(
          initialSelection: AiStyle.aiDefault,
          dropdownMenuEntries: [
            DropdownMenuEntry(
              value: AiStyle.aiDefault,
              label: 'Predeterminada',
            ),
            DropdownMenuEntry(
              value: AiStyle.professional,
              label: 'Profesional',
            ),
            DropdownMenuEntry(value: AiStyle.friendly, label: 'Amigable'),
            DropdownMenuEntry(value: AiStyle.honest, label: 'Franca'),
            DropdownMenuEntry(
              value: AiStyle.extravagant,
              label: 'Extravagante',
            ),
            DropdownMenuEntry(value: AiStyle.nerd, label: 'Nerd'),
          ],
        ),
      ],
    );
  }
}

class _AiCustomInstructionsField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        HeadlineMediumText(text: 'Instrucciones personalizadas'),

        CustomListTextFormField(
          hintText: 'Eres un profesor de matemáticas amigable.',
          multiline: true,
        ),
      ],
    );
  }
}

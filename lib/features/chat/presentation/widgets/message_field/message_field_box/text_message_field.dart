import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:yes_no_app/features/shared/widgets/fields/fields.dart';

import 'package:yes_no_app/features/chat/presentation/providers/providers.dart';

/// Text Message field for create [TextMessage].
class TextMessageField extends StatelessWidget {
  const TextMessageField({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatTextInputProvider chatTextInputProvider = context
        .watch<ChatTextInputProvider>();

    return TransparentTextFormField(
      hintText: 'Message',
      // onFieldSubmitted: (value) {
      //   chatTextInputProvider.submitField(value);
      // },
      focusNode: chatTextInputProvider.focusNode,
      textEditingController: chatTextInputProvider.textController,
      padding: EdgeInsets.all(0),
      multiline: true,
      isDense: true,
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:yes_no_app/features/chat/presentation/providers/providers.dart';
import 'package:yes_no_app/features/chat/presentation/widgets/widgets.dart';

class ChatScreen extends StatelessWidget {
  static const String routeName = 'chat';

  final String id;

  const ChatScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    // Scaffold key, used for close drawer
    final scaffoldKey = GlobalKey<ScaffoldState>();

    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      backgroundColor: themeProvider.appTheme.chatTheme.backgroundColor,

      drawer: SideMenu(scaffoldKey: scaffoldKey),
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: colorScheme.surfaceContainer,
          systemNavigationBarColor: colorScheme.surfaceContainerHigh,
        ),

        backgroundColor: colorScheme.surfaceContainer,

        centerTitle: false,
        title: Row(
          spacing: 16,
          children: [
            Center(
              child: SizedBox.square(
                dimension: 40,
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/images/ai_teacher.png'),
                ),
              ),
            ),
            Text(
              'TeaChat',
              style: textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          if (themeProvider.appTheme.chatTheme.backgroundImage != null)
            SizedBox.expand(
              child: Image.file(
                File(themeProvider.appTheme.chatTheme.backgroundImage!),
                fit: BoxFit.cover,
              ),
            ),
          _ChatBody(),
        ],
      ),
    );
  }
}

class _ChatBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Column(
        spacing: 4,
        children: [
          // Message List
          Expanded(
            child: chatProvider.messageList.isEmpty
                ? _ChatWelcome()
                : _ChatView(),
          ),

          // Message field
          MessageField(
            onSendTextMessage: chatProvider.sendTextMessage,
            onSendVoiceMessage: chatProvider.sendVoiceMessage,
          ),
        ],
      ),
    );
  }
}

class _ChatWelcome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '¿Qué vamos a aprender hoy?',
        style: TextStyle(
          fontSize: 45,
          height: 1.2,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(5)),
        child: ListView.builder(
          controller: chatProvider.chatScrollController,
          itemCount: chatProvider.messageList.length,
          itemBuilder: (context, index) {
            final message = chatProvider.messageList[index];

            return BubbleMessage(message: message);
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'package:yes_no_app/features/chat/domain/domain.dart';
import 'package:yes_no_app/features/chat/infrastructure/infrastructure.dart';

class ChatProvider extends ChangeNotifier {
  /// [ScrollController] of the chat screen,
  final ScrollController chatScrollController = ScrollController();

  /// A [ChatRepositoryImplementation] that targets a [ChatDatasource]
  /// to make petitions.
  final ChatRepositoryImplementation chatRepository =
      ChatRepositoryImplementation(chatDatasource: AiDatasource());

  /// Is processing a [Message]?.
  bool _isProcessingAMessage = false;
  bool get isProcessingAMessage => _isProcessingAMessage;

  /// The [ChatProvider] current messageList.
  List<Message> messageList = [];

  /// Create send a new [TextMessage] from [String].
  Future<void> sendTextMessage(TextMessage message) async {
    if (message.text.isEmpty) return;

    // Add text message to state before sending it to repository.
    _isProcessingAMessage = true;
    addNewTextMessage(message.copyWith(wasProcessed: false));

    // Send text message to repository and save response to a variable
    final List<Message>? response = await chatRepository.processTextMessage(
      message,
    );

    // Mark text message as read.
    markTextMessageAsProcessed(message);

    // Add response messages to messageList
    if (response != null) {
      messageList.addAll(response);
      notifyListeners();
      moveScrollToBottom();
    }
  }

  Future<void> sendVoiceMessage(VoiceMessage voiceMessage) async {
    // Add voice message to state before sending it to repository.
    _isProcessingAMessage = true;

    // Add text message to state before sending it to repository.
    addNewVoiceMessage(voiceMessage);

    // Send text message to repository to process it.
    final List<Message>? response = await chatRepository.processVoiceMessage(
      voiceMessage,
    );

    // Mark voice message as read.
    markVoiceMessageAsProcessed(voiceMessage);

    // Add response messages to messageList
    if (response != null) {
      messageList.addAll(response);

      notifyListeners();
      moveScrollToBottom();
    }
  }

  /// Add a new [TextMessage]
  void addNewTextMessage(TextMessage message) {
    // Add message to local list.
    messageList.add(message);

    // Update state.
    notifyListeners();
    moveScrollToBottom();
  }

  /// add a new [VoiceMessage]
  void addNewVoiceMessage(VoiceMessage voiceMessage) {
    // Add message to local list.
    messageList.add(voiceMessage);

    // Update state.
    notifyListeners();
    moveScrollToBottom();
  }

  /// Mark [TextMessage] as processed.
  ///
  /// NOTE: Currently replaces the last message from messageList with the message.
  void markTextMessageAsProcessed(TextMessage message) {
    // Remove last TextMessage (the last message must be last).
    messageList.removeLast();

    // Change wasProcessed to true in a "new" message.
    final processedMessage = message.copyWith(wasProcessed: true);

    // Add message to local list.
    addNewTextMessage(processedMessage);

    // Mark that message was processed on state.
    _isProcessingAMessage = false;

    // Update state.
    notifyListeners();
    moveScrollToBottom();
  }

  /// Mark [VoiceMessage] as processed.
  ///
  /// NOTE: Currently replaces the last message from messageList with the message.
  void markVoiceMessageAsProcessed(VoiceMessage message) {
    // Remove last VoiceMessage (the last message must be last).
    messageList.removeLast();

    // Change wasProcessed to true in a "new" message.
    final processedMessage = message.copyWith(wasProcessed: true);

    // Add message to local list.
    addNewVoiceMessage(processedMessage);

    // Mark that message was processed on state.
    _isProcessingAMessage = false;

    // Update state.
    notifyListeners();
    moveScrollToBottom();
  }

  /// Indicate [chatScrollController] to move to bottom.
  /// Note that the movement is animated.
  Future<void> moveScrollToBottom() async {
    // Delay animation due animation rendering problems.
    await Future.delayed(const Duration(milliseconds: 100));

    // Run animation
    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}

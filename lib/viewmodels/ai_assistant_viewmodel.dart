import 'package:flutter/material.dart';
import '../services/gemini_services.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

class AIAssistantViewModel extends ChangeNotifier {
  final GeminiService _geminiService;
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  final TextEditingController textController = TextEditingController();

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;

  AIAssistantViewModel(this._geminiService) {
    // Welcome message
    _messages.add(ChatMessage(
      text: 'Assalamualaikum! Saya asisten Muslim AI yang siap membantu kamu tentang ibadah, doa, Al-Quran, dan hal-hal Islami lainnya. Ada yang bisa saya bantu? 🤲',
      isUser: false,
    ));
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    _messages.add(ChatMessage(text: text.trim(), isUser: true));
    textController.clear();
    _isLoading = true;
    notifyListeners();

    final response = await _geminiService.getResponse(text);
    
    _messages.add(ChatMessage(text: response, isUser: false));
    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }
}

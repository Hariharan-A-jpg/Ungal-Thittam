import 'package:flutter/material.dart';
import '../services/ai_engine.dart';
import '../models/user_profile_model.dart';

class AIProvider extends ChangeNotifier {
  final AIEngine _engine = AIEngine();

  final List<AIChatMessage> _messages = [];
  bool _isTyping = false;

  List<AIChatMessage> get messages => List.unmodifiable(_messages);
  bool get isTyping => _isTyping;

  AIProvider() {
    // Welcome message
    _messages.add(AIChatMessage(
      text:
          'Hello! 👋 I\'m your AI assistant for Ungal Thittam.\n\nAsk me anything like:\n• "Show farmer schemes"\n• "Scholarship for SC students"\n• "Women welfare schemes"\n• "Health insurance"\n• Or type in Tamil: "விவசாயி திட்டங்கள்"',
      isUser: false,
    ));
  }

  List<AISchemeResult> getRecommendations(UserProfileModel? profile) {
    if (profile == null) return [];
    return _engine.getRecommendations(profile);
  }

  Future<void> sendMessage(String text, UserProfileModel? profile) async {
    if (text.trim().isEmpty) return;

    _messages.add(AIChatMessage(text: text, isUser: true));
    _isTyping = true;
    notifyListeners();

    // Simulate AI thinking delay
    await Future.delayed(const Duration(milliseconds: 900));

    final response = _engine.generateResponse(text, profile);
    _messages.add(response);
    _isTyping = false;
    notifyListeners();
  }

  void clearChat() {
    _messages.clear();
    _messages.add(AIChatMessage(
      text:
          'Hello! 👋 I\'m your AI assistant. Ask me about Tamil Nadu government schemes!',
      isUser: false,
    ));
    notifyListeners();
  }
}

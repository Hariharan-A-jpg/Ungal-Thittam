import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';
import 'voice_response_sanitizer.dart';

/// Central Voice Service for Speech-to-Text (STT) and Text-to-Speech (TTS).
/// Optimized for Tamil language (ta-IN) with graceful fallback to English.
/// Guarantees speech response sanitization (no technical AI/RAG jargon),
/// non-overlapping playback, and instant voice interruption upon user speech.
class VoiceService extends ChangeNotifier {
  static final VoiceService _instance = VoiceService._internal();
  factory VoiceService() => _instance;
  VoiceService._internal() {
    _initTts();
  }

  final stt.SpeechToText _speechToText = stt.SpeechToText();
  final FlutterTts _flutterTts = FlutterTts();

  bool _sttInitialized = false;
  bool _isListening = false;
  bool _isSpeaking = false;
  String _lastWords = '';
  String _targetLocale = 'ta_IN';

  bool get isListening => _isListening;
  bool get isSpeaking => _isSpeaking;
  bool get isAvailable => _sttInitialized;
  String get lastWords => _lastWords;
  String get targetLocale => _targetLocale;

  /// Initialize Speech-to-Text & Text-to-Speech engines
  Future<bool> initVoiceService() async {
    try {
      if (!_sttInitialized) {
        _sttInitialized = await _speechToText.initialize(
          onStatus: (status) {
            debugPrint('[VoiceService] STT Status: $status');
            if (status == 'done' || status == 'notListening') {
              _isListening = false;
              notifyListeners();
            }
          },
          onError: (errorNotification) {
            debugPrint('[VoiceService] STT Error: ${errorNotification.errorMsg}');
            _isListening = false;
            notifyListeners();
          },
        );
      }

      // Check available STT locales and set Tamil if supported
      if (_sttInitialized) {
        final locales = await _speechToText.locales();
        final taLocale = locales.firstWhere(
          (l) => l.localeId.startsWith('ta'),
          orElse: () => locales.firstWhere(
            (l) => l.localeId.startsWith('en'),
            orElse: () => stt.LocaleName('ta_IN', 'Tamil'),
          ),
        );
        _targetLocale = taLocale.localeId;
        debugPrint('[VoiceService] Selected STT locale: $_targetLocale');
      }
    } catch (e) {
      debugPrint('[VoiceService] STT initialization warning: $e');
      _sttInitialized = false;
    }

    return _sttInitialized;
  }

  /// Initialize TTS settings
  void _initTts() async {
    try {
      await _flutterTts.setLanguage('ta-IN');
      await _flutterTts.setSpeechRate(0.46); // Natural conversational speed for Tamil
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setPitch(1.0);

      _flutterTts.setStartHandler(() {
        _isSpeaking = true;
        notifyListeners();
      });

      _flutterTts.setCompletionHandler(() {
        _isSpeaking = false;
        notifyListeners();
      });

      _flutterTts.setCancelHandler(() {
        _isSpeaking = false;
        notifyListeners();
      });

      _flutterTts.setErrorHandler((msg) {
        debugPrint('[VoiceService] TTS Error: $msg');
        _isSpeaking = false;
        notifyListeners();
      });
    } catch (e) {
      debugPrint('[VoiceService] TTS init error: $e');
    }
  }

  /// Start listening to user Tamil/English speech.
  /// Automatically interrupts and stops any active TTS speech output.
  Future<void> startListening({
    required Function(String text, bool isFinal) onResult,
  }) async {
    // Interrupt any active TTS output immediately
    await stopSpeaking();

    if (_isListening) return;

    final available = await initVoiceService();
    if (!available) {
      debugPrint('[VoiceService] Speech recognition not available on this device');
      return;
    }

    _lastWords = '';
    _isListening = true;
    notifyListeners();

    try {
      await _speechToText.listen(
        onResult: (result) {
          _lastWords = result.recognizedWords;
          onResult(_lastWords, result.finalResult);
          notifyListeners();
        },
        localeId: _targetLocale,
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 4),
        partialResults: true,
        cancelOnError: false,
        listenMode: stt.ListenMode.dictation,
      );
    } catch (e) {
      debugPrint('[VoiceService] Listen error: $e');
      _isListening = false;
      notifyListeners();
    }
  }

  /// Stop listening
  Future<void> stopListening() async {
    if (!_isListening) return;
    try {
      await _speechToText.stop();
    } catch (_) {}
    _isListening = false;
    notifyListeners();
  }

  /// Speak out text via Text-to-Speech.
  /// Automatically sanitizes the text through VoiceResponseSanitizer to
  /// guarantee no RAG/AI technical jargon, markdown, or URLs are ever spoken.
  Future<void> speak(String text, {String locale = 'ta-IN'}) async {
    if (text.trim().isEmpty) return;

    try {
      // Ensure previous audio is completely stopped before speaking
      await stopSpeaking();

      // Detect if text is Tamil script
      final isTamil = text.runes.any((r) => r >= 0x0B80 && r <= 0x0BFF);

      // Sanitize text (strips RAG, vectors, internal jargon, markdown, URLs)
      final cleanText = VoiceResponseSanitizer.sanitize(text, isTamil: isTamil);
      if (cleanText.isEmpty) return;

      final lang = isTamil ? 'ta-IN' : locale;

      await _flutterTts.setLanguage(lang);
      await _flutterTts.setSpeechRate(0.46);
      await _flutterTts.speak(cleanText);
    } catch (e) {
      debugPrint('[VoiceService] Speak error: $e');
      _isSpeaking = false;
      notifyListeners();
    }
  }

  /// Stop current TTS speech output
  Future<void> stopSpeaking() async {
    try {
      await _flutterTts.stop();
    } catch (_) {}
    _isSpeaking = false;
    notifyListeners();
  }
}

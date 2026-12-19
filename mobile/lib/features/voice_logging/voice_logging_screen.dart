import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/services/speech_service.dart';
import 'package:bioshield_ai/providers/sync_provider.dart';
import 'package:bioshield_ai/providers/sync_status_provider.dart';
import 'package:bioshield_ai/providers/language_provider.dart';

class VoiceLoggingScreen extends ConsumerStatefulWidget {
  const VoiceLoggingScreen({super.key});

  @override
  ConsumerState<VoiceLoggingScreen> createState() => _VoiceLoggingScreenState();
}

class _VoiceLoggingScreenState extends ConsumerState<VoiceLoggingScreen> {
  final TextEditingController _descriptionController = TextEditingController();
  bool _isListening = false;
  final SpeechService _speechService = SpeechService();

  String _getLocaleId(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'en-US';
      case 'hi':
        return 'hi-IN';
      case 'kn':
        return 'kn-IN';
      case 'mr':
        return 'mr-IN';
      case 'pa':
        return 'pa-IN';
      case 'or':
        return 'or-IN';
      case 'bn':
        return 'bn-IN';
      case 'gu':
        return 'gu-IN';
      case 'ml':
        return 'ml-IN';
      case 'as':
        return 'as-IN';
      case 'ta':
        return 'ta-IN';
      case 'te':
        return 'te-IN';
      case 'ks':
        return 'ks-IN';
      default:
        return 'en-US';
    }
  }

  @override
  void initState() {
    super.initState();
    _speechService.initialize();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _startListening() async {
    final initialized = await _speechService.initialize();
    if (!initialized) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.speechNotAvailable)),
        );
      }
      return;
    }

    final language = ref.read(languageProviderNotifier);
    final localeId = _getLocaleId(language);

    setState(() {
      _isListening = true;
      _descriptionController.clear();
    });

    await _speechService.startListening((result) {
      setState(() {
        _descriptionController.text = result;
      });
    }, localeId: localeId);
  }

  Future<void> _stopListening() async {
    await _speechService.stopListening();
    setState(() {
      _isListening = false;
    });
  }

  Future<void> _confirmLog() async {
    if (_descriptionController.text.isEmpty) return;

    await ref.read(syncServiceProvider).enqueueLog(
      type: 'routine',
      category: 'voice',
      description: _descriptionController.text,
    );

    ref.read(syncStatusProvider.notifier).updatePendingCount(1);
    ref.read(syncServiceProvider).processQueue();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.savedSuccessfully)),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.voiceLogTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: _isListening ? AppColors.alert.withOpacity(0.1) : null,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      _isListening ? Icons.mic : Icons.mic_none,
                      size: 64,
                      color: _isListening ? AppColors.alert : AppColors.textSecondary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _isListening ? l10n.listening : l10n.startListening,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (_isListening)
                          ElevatedButton.icon(
                            onPressed: _stopListening,
                            icon: const Icon(Icons.stop),
                            label: Text(l10n.stopListening),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.alert,
                              foregroundColor: Colors.white,
                            ),
                          )
                        else
                          ElevatedButton.icon(
                            onPressed: _startListening,
                            icon: const Icon(Icons.mic),
                            label: Text(l10n.startListening),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.voiceTranscript,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _descriptionController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: l10n.transcriptPlaceholder,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _confirmLog,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(l10n.confirmLog),
            ),
          ],
        ),
      ),
    );
  }
}

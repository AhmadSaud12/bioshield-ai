import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/providers/language_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final language = ref.watch(languageProviderNotifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          ListTile(
            title: Text(l10n.language),
            subtitle: Text(_getLanguageName(language, l10n)),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(l10n.selectLanguage),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _languageTile(context, ref, 'en', l10n.english, language),
                      _languageTile(context, ref, 'hi', l10n.hindi, language),
                      _languageTile(context, ref, 'kn', l10n.kannada, language),
                      _languageTile(context, ref, 'mr', l10n.marathi, language),
                      _languageTile(context, ref, 'pa', l10n.punjabi, language),
                      _languageTile(context, ref, 'or', l10n.odia, language),
                      _languageTile(context, ref, 'bn', l10n.bengali, language),
                      _languageTile(context, ref, 'gu', l10n.gujarati, language),
                      _languageTile(context, ref, 'ml', l10n.malayalam, language),
                      _languageTile(context, ref, 'as', l10n.assamese, language),
                      _languageTile(context, ref, 'ta', l10n.tamil, language),
                      _languageTile(context, ref, 'te', l10n.telugu, language),
                      _languageTile(context, ref, 'ks', l10n.kashmiri, language),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  String _getLanguageName(String code, AppLocalizations l10n) {
    switch (code) {
      case 'en':
        return l10n.english;
      case 'hi':
        return l10n.hindi;
      case 'kn':
        return l10n.kannada;
      case 'mr':
        return l10n.marathi;
      case 'pa':
        return l10n.punjabi;
      case 'or':
        return l10n.odia;
      case 'bn':
        return l10n.bengali;
      case 'gu':
        return l10n.gujarati;
      case 'ml':
        return l10n.malayalam;
      case 'as':
        return l10n.assamese;
      case 'ta':
        return l10n.tamil;
      case 'te':
        return l10n.telugu;
      case 'ks':
        return l10n.kashmiri;
      default:
        return code;
    }
  }

  Widget _languageTile(BuildContext context, WidgetRef ref, String code, String name, String currentLang) {
    return ListTile(
      title: Text(name),
      trailing: currentLang == code ? const Icon(Icons.check, color: AppColors.primary) : null,
      onTap: () async {
        await ref.read(languageProviderNotifier.notifier).setLanguage(code);
        if (context.mounted) {
          Navigator.pop(context);
        }
      },
    );
  }
}

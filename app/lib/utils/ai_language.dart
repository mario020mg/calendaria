import 'dart:ui' show Locale;

/// English names of the 24 official EU languages, by language code. The AI
/// prompts name the reply language in English so every model understands it.
const _euLanguageNames = {
  'bg': 'Bulgarian',
  'hr': 'Croatian',
  'cs': 'Czech',
  'da': 'Danish',
  'nl': 'Dutch',
  'en': 'English',
  'et': 'Estonian',
  'fi': 'Finnish',
  'fr': 'French',
  'de': 'German',
  'el': 'Greek',
  'hu': 'Hungarian',
  'ga': 'Irish',
  'it': 'Italian',
  'lv': 'Latvian',
  'lt': 'Lithuanian',
  'mt': 'Maltese',
  'pl': 'Polish',
  'pt': 'Portuguese',
  'ro': 'Romanian',
  'sk': 'Slovak',
  'sl': 'Slovenian',
  'es': 'Spanish',
  'sv': 'Swedish',
};

/// The language the AI must write in, for the app's active [locale]:
/// `{'code': 'es', 'name': 'Spanish'}`. A null locale or one outside the EU
/// languages falls back to English, like the app itself.
Map<String, String> aiLanguage(Locale? locale) {
  final code = locale?.languageCode.toLowerCase();
  final name = _euLanguageNames[code];
  return name == null
      ? const {'code': 'en', 'name': 'English'}
      : {'code': code!, 'name': name};
}

/// The instruction added to every AI prompt so its text comes back in
/// [language] (see [aiLanguage]).
String aiLanguageInstruction(Map<String, String> language) =>
    'LANGUAGE: The user\'s app language is ${language['name']} '
    '(${language['code']}). Write every human-readable text you return '
    '(reasoning, descriptions, names, warnings) in ${language['name']}. '
    'Keep JSON keys and enum values (such as kind and action) in English.';

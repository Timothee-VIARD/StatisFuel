import 'dart:convert';
import 'dart:io';

/// Writes `docs/privacy.html`, the public privacy policy asked by the Play
/// Store, from the texts of the app:
/// `dart run scripts/build_privacy_page.dart`
void main() => File('docs/privacy.html').writeAsStringSync(buildPrivacyPage());

String buildPrivacyPage() {
  const languages = {
    'fr': 'Français',
    'en': 'English',
    'es': 'Español',
    'de': 'Deutsch',
    'pt': 'Português',
    'it': 'Italiano',
  };
  final links = [
    for (final MapEntry(key: code, value: name) in languages.entries)
      '<a href="#$code">$name</a>',
  ].join(' · ');
  final articles = languages.keys.map(_article).join('\n');
  return '''
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>StatisFuel – Politique de confidentialité / Privacy policy</title>
<style>
:root { color-scheme: light dark; }
body { font: 16px/1.6 system-ui, sans-serif; max-width: 42rem; margin: 0 auto; padding: 1.5rem 1rem 4rem; }
article { border-top: 1px solid #8886; margin-top: 2.5rem; }
h2 { font-size: 1.1rem; margin-top: 1.8rem; }
p { white-space: pre-line; overflow-wrap: anywhere; }
</style>
</head>
<body>
<nav>$links</nav>
$articles
</body>
</html>
''';
}

String _article(String language) {
  const escape = HtmlEscape(HtmlEscapeMode.element);
  final json = jsonDecode(
    File('lib/i18n/$language.i18n.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final texts = (json['settings'] as Map<String, dynamic>)['privacy']
      as Map<String, dynamic>;
  String text(Map<String, dynamic> from, String key) =>
      escape.convert(from[key] as String);
  final sections = [
    for (final section
        in (texts['sections'] as List).cast<Map<String, dynamic>>())
      '<h2>${text(section, 'title')}</h2>\n<p>${text(section, 'text')}</p>',
  ].join('\n');
  return '<article id="$language" lang="$language">\n'
      '<h1>StatisFuel – ${text(texts, 'title')}</h1>\n'
      '<p>${text(texts, 'updated')}</p>\n'
      '$sections\n'
      '</article>';
}

import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';

class T {
  final Locale locale;
  Map<String, String> _map = {};
  T(this.locale);

  static T of(BuildContext context) {
    return Localizations.of<T>(context, T)!;
  }

  Future<void> load() async {
    final path = 'assets/lang/${locale.languageCode}.json';
    final data = await rootBundle.loadString(path);
    _map = (jsonDecode(data) as Map).map((k, v) => MapEntry(k.toString(), v.toString()));
  }

  String t(String key) => _map[key] ?? key;
}

class TDelegate extends LocalizationsDelegate<T> {
  const TDelegate();
  @override bool isSupported(Locale locale) => ['en','ar'].contains(locale.languageCode);
  @override Future<T> load(Locale locale) async {
    final t = T(locale);
    await t.load();
    return t;
  }
  @override bool shouldReload(covariant LocalizationsDelegate<T> old) => false;
}
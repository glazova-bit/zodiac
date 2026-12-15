import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'zodiac_page.dart';

void main() {
  runApp(const ZodiacApp());
}

class ZodiacApp extends StatelessWidget {
  const ZodiacApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zodiac App',
      debugShowCheckedModeBanner: false,
      // --- РУССКИЙ ЯЗЫК ДЛЯ КАЛЕНДАРЯ ---
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ru'),
        Locale('en'),
      ],
      // -----------------------------------
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ZodiacPage(),
    );
  }
}

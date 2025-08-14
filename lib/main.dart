import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'src/screens/dashboard.dart';
import 'src/utils/i18n.dart';
import 'src/utils/guard.dart';

void main() => runApp(const InvestAiApp());

class InvestAiApp extends StatefulWidget {
  const InvestAiApp({super.key});
  @override State<InvestAiApp> createState()=>_InvestAiAppState();
}
class _InvestAiAppState extends State<InvestAiApp> {
  bool passed = false;
  @override Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InvestAi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00ADB5), brightness: Brightness.dark),
        useMaterial3: true,
      ),
      locale: const Locale('en'),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        TDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Stack(children: [
        if(passed) const DashboardScreen(),
        GuardGate(onPassed: ()=>setState(()=>passed=true)),
      ]),
    );
  }
}
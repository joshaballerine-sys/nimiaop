import 'package:flutter/material.dart';
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('About')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('InvestAi invests deposits using an internal smart strategy across top crypto assets. Displayed profits are simulated (non-withdrawable). Withdrawals are processed manually by email after 30 days.'),
      ));
  }
}
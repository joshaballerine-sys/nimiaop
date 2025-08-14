import 'package:flutter/material.dart';
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Terms')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Min hold 30 days. Early withdrawal returns principal only. Profits and referral bonuses are display-only and not withdrawable inside the app; payouts are handled manually by email.'),
      ));
  }
}
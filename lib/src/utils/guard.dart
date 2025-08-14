import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/i18n.dart';
import '../screens/auth.dart';

const _whitelistEmail = 'nimafarzadi21@gmail.com';

class GuardGate extends StatefulWidget {
  final VoidCallback onPassed;
  const GuardGate({super.key, required this.onPassed});
  @override State<GuardGate> createState()=>_GuardGateState();
}
class _GuardGateState extends State<GuardGate> {
  bool? allowed;
  @override void initState(){ super.initState(); _check(); }
  Future<void> _check() async {
    final sp = await SharedPreferences.getInstance();
    String? email = sp.getString('user_email');
    if (email == null) {
      if (!mounted) return;
      final ok = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_)=>const AuthScreen()));
      if (ok != true) { setState(()=>allowed=false); return; }
      email = sp.getString('user_email');
    }
    String? country;
    try {
      final res = await http.get(Uri.parse('https://ipapi.co/json/'));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        country = (data['country'] ?? '').toString();
      }
    } catch (_) {}
    if (country == 'IR' && email != _whitelistEmail) {
      setState(()=>allowed=false);
    } else {
      setState(()=>allowed=true);
      widget.onPassed();
    }
  }
  @override Widget build(BuildContext context) {
    final t = T.of(context);
    if (allowed == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (allowed == false) {
      return Scaffold(body: Center(child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.block, size: 72),
          const SizedBox(height: 12),
          Text(t.t('accessDeniedTitle'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(t.t('accessDeniedBody'), textAlign: TextAlign.center),
        ]),
      )));
    }
    return const SizedBox.shrink();
  }
}
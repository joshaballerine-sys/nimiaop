import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/i18n.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override State<AuthScreen> createState()=>_AuthScreenState();
}
class _AuthScreenState extends State<AuthScreen> {
  final c = TextEditingController();
  @override Widget build(BuildContext context) {
    final t = T.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(t.t('signin'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: c, decoration: InputDecoration(labelText: t.t('email'))),
          const SizedBox(height: 12),
          FilledButton(onPressed: () async {
            final sp = await SharedPreferences.getInstance();
            await sp.setString('user_email', c.text.trim());
            await sp.setDouble('capital', sp.getDouble('capital') ?? 0);
            await sp.setInt('invites', sp.getInt('invites') ?? 0);
            if (!mounted) return;
            Navigator.of(context).pop(true);
          }, child: Text(t.t('continue')))
        ]),
      ),
    );
  }
}
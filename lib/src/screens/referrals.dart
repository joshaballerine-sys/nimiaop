import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/i18n.dart';
import '../services/referrals.dart';

class ReferralsScreen extends StatefulWidget {
  const ReferralsScreen({super.key});
  @override State<ReferralsScreen> createState()=>_ReferralsScreenState();
}
class _ReferralsScreenState extends State<ReferralsScreen> {
  int invites = 0;
  @override void initState(){ super.initState(); _load(); }
  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    invites = sp.getInt('invites') ?? 0;
    setState((){});
  }
  @override Widget build(BuildContext context) {
    final t = T.of(context);
    final rate = referralBonusRate(invites);
    return Scaffold(
      appBar: AppBar(title: Text(t.t('referrals'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${t.t('invited')}: $invites'),
          const SizedBox(height: 8),
          Text('${t.t('bonus')}: ${(rate*100).toStringAsFixed(0)}%'),
          const SizedBox(height: 16),
          OutlinedButton(onPressed: () async {
            // demo add referral
            final sp = await SharedPreferences.getInstance();
            invites += 1;
            await sp.setInt('invites', invites);
            setState((){});
          }, child: const Text('Add referral (demo)')),
        ]),
      ),
    );
  }
}
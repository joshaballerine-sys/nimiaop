import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/i18n.dart';
import '../services/referrals.dart';
import 'deposit.dart';
import 'referrals.dart';
import 'about.dart';
import 'terms.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override State<DashboardScreen> createState()=>_DashboardScreenState();
}
class _DashboardScreenState extends State<DashboardScreen> {
  double capital = 0;
  double displayProfit = 0;
  int invites = 0;
  DateTime? lockUntil;
  @override void initState(){ super.initState(); _load(); }
  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    capital = sp.getDouble('capital') ?? 0;
    invites = sp.getInt('invites') ?? 0;
    final lastOpen = DateTime.tryParse(sp.getString('last_open') ?? '');
    displayProfit = sp.getDouble('display_profit') ?? 0;
    if (lastOpen == null || DateTime.now().difference(lastOpen).inDays >= 1) {
      // add 3% of total capital to display only
      displayProfit += capital * 0.03;
      await sp.setDouble('display_profit', displayProfit);
      await sp.setString('last_open', DateTime.now().toIso8601String());
    }
    final lockString = sp.getString('lock_until');
    lockUntil = lockString != null ? DateTime.tryParse(lockString) : null;
    setState((){});
  }
  @override Widget build(BuildContext context) {
    final t = T.of(context);
    final df = NumberFormat("#,##0.00");
    final bonus = referralBonusRate(invites);
    return Scaffold(
      appBar: AppBar(title: Text(t.t('dashboard'))),
      drawer: Drawer(child: ListView(children: [
        DrawerHeader(child: Column(children:[
          Image.asset('assets/logo.png', height: 72),
          const SizedBox(height: 8),
          Text('InvestAi', style: Theme.of(context).textTheme.titleLarge),
        ])),
        ListTile(title: Text(t.t('about')), onTap: ()=>Navigator.push(context, MaterialPageRoute(builder:(_)=>const AboutScreen()))),
        ListTile(title: Text(t.t('terms')), onTap: ()=>Navigator.push(context, MaterialPageRoute(builder:(_)=>const TermsScreen()))),
      ])),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${t.t('totalCapital')}: ${df.format(capital)}'),
          const SizedBox(height: 8),
          Text('${t.t('dailyProfit')}: ${df.format(displayProfit)}'),
          const SizedBox(height: 8),
          if(lockUntil!=null) Text('${t.t('locked')}: ${DateFormat.yMd().format(lockUntil!)}'),
          const SizedBox(height: 16),
          Wrap(spacing: 8, children: [
            FilledButton(onPressed: () async {
              await Navigator.of(context).push(MaterialPageRoute(builder:(_)=>const DepositScreen()));
              _load();
            }, child: Text(t.t('deposit'))),
            OutlinedButton(onPressed: (){
              Navigator.of(context).push(MaterialPageRoute(builder:(_)=>const ReferralsScreen()));
            }, child: Text(t.t('referrals'))),
          ]),
          const SizedBox(height: 20),
          Text('${t.t('bonus')}: ${(bonus*100).toStringAsFixed(0)}%'),
        ]),
      ),
    );
  }
}
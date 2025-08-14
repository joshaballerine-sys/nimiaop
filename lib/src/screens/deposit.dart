import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/i18n.dart';
import '../services/payments.dart';

class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});
  @override State<DepositScreen> createState()=>_DepositScreenState();
}
class _DepositScreenState extends State<DepositScreen> {
  final cAmount = TextEditingController();
  String payCurrency = 'usdttrc20';
  String? invoiceUrl;
  String? paymentId;
  final apiKey = 'SXBM8QP-N1B4YKN-QG8WJ1M-HYDPTH1';

  @override Widget build(BuildContext context) {
    final t = T.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(t.t('deposit'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextField(controller: cAmount, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: t.t('amountUsd'))),
          const SizedBox(height: 8),
          DropdownButton<String>(value: payCurrency, items: const [
            DropdownMenuItem(value:'usdttrc20', child: Text('USDT (TRC20)')),
            DropdownMenuItem(value:'btc', child: Text('BTC')),
            DropdownMenuItem(value:'eth', child: Text('ETH')),
            DropdownMenuItem(value:'bnbbsc', child: Text('BNB (BSC)')),
            DropdownMenuItem(value:'ltc', child: Text('LTC')),
          ], onChanged: (v)=>setState(()=>payCurrency=v!)),
          const SizedBox(height: 12),
          FilledButton(onPressed: () async {
            final nwp = NowPayments(apiKey);
            final amount = double.tryParse(cAmount.text.trim()) ?? 0;
            final orderId = 'INV-${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(9999)}';
            final inv = await nwp.createInvoice(
              amountUSD: amount, payCurrency: payCurrency, orderId: orderId,
              successUrl: 'https://nowpayments.io', cancelUrl: 'https://nowpayments.io',
            );
            invoiceUrl = inv['invoice_url']?.toString();
            paymentId = inv['payment_id']?.toString();
            setState((){});
          }, child: Text(T.of(context).t('createInvoice'))),
          if (invoiceUrl!=null) ...[
            const SizedBox(height: 12),
            SelectableText(invoiceUrl!),
            const SizedBox(height: 6),
            FilledButton(onPressed: () async {
              // simulate confirmation: add to capital and set 30-day lock
              final sp = await SharedPreferences.getInstance();
              final old = sp.getDouble('capital') ?? 0;
              final amount = double.tryParse(cAmount.text.trim()) ?? 0;
              await sp.setDouble('capital', old + amount);
              final lock = DateTime.now().add(const Duration(days: 30));
              await sp.setString('lock_until', lock.toIso8601String());
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Simulated deposit recorded.')));
            }, child: const Text('Mark as Paid (demo)')),
          ]
        ]),
      ),
    );
  }
}
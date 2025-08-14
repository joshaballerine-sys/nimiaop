import 'dart:convert';
import 'package:http/http.dart' as http;

class NowPayments {
  final String apiKey;
  static const String base = 'https://api.nowpayments.io/v1';
  NowPayments(this.apiKey);

  Future<Map<String,dynamic>> createInvoice({
    required double amountUSD,
    required String payCurrency, // e.g., 'usdttrc20','btc','eth'
    required String orderId,
    required String successUrl,
    required String cancelUrl,
  }) async {
    final body = {
      'price_amount': amountUSD,
      'price_currency': 'usd',
      'pay_currency': payCurrency,
      'order_id': orderId,
      'order_description': 'InvestAi deposit',
      'success_url': successUrl,
      'cancel_url': cancelUrl,
    };
    final res = await http.post(Uri.parse('$base/invoice'), 
      headers: {'x-api-key': apiKey, 'Content-Type':'application/json'},
      body: jsonEncode(body));
    if (res.statusCode >= 200 && res.statusCode < 300) {
      return jsonDecode(res.body) as Map<String,dynamic>;
    }
    throw Exception('Invoice failed: ${res.statusCode} ${res.body}');
  }

  Future<Map<String,dynamic>> getPaymentStatus(String paymentId) async {
    final res = await http.get(Uri.parse('$base/payment/$paymentId'), headers: {'x-api-key': apiKey});
    if (res.statusCode == 200) {
      return jsonDecode(res.body) as Map<String,dynamic>;
    }
    throw Exception('Status failed: ${res.statusCode} ${res.body}');
  }
}
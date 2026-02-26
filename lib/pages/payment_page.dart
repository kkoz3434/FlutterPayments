import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:orders_interview/providers/order_providers.dart';
import 'package:orders_interview/widgets/payment_keyboard.dart';

class PaymentPage extends ConsumerStatefulWidget {
  const PaymentPage({super.key});

  @override
  ConsumerState<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends ConsumerState<PaymentPage> {
  int _amountInCents = 0;

  void _onDigitTap(int digit) {
    setState(() {
      _amountInCents = _amountInCents * 10 + digit;
    });
  }

  void _onDeleteTap() {
    setState(() {
      _amountInCents = _amountInCents ~/ 10;
    });
  }

  String get _formattedAmount {
    final value = _amountInCents / 100;
    return value.toStringAsFixed(2);
  }

  void _onPay(double orderTotal) {
    final paidAmount = _amountInCents / 100;
    ref.read(orderProvider.notifier).markPaid(paidAmount);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final orderTotal = ref.watch(orderTotalProvider);
    final orderTotalInCents = (orderTotal * 100).round();
    final isExactAmount = _amountInCents == orderTotalInCents;

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _buildTopCard(orderTotal, isExactAmount, context),
            ),
          ),
          PaymentKeyboard(
            onDigitTap: _onDigitTap,
            onDeleteTap: _onDeleteTap,
            onPay: () => _onPay(orderTotal),
            isPayEnabled: isExactAmount,
          ),
        ],
      ),
    );
  }

  Card _buildTopCard(double orderTotal, bool isExactAmount, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Order total', style: TextStyle(fontSize: 16)),
                Text(
                  '£ ${orderTotal.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Divider(color: Colors.grey.shade300, thickness: 1),
            const SizedBox(height: 8),
            const Text('Entered amount', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            _buildPaymentContainer(isExactAmount, context),
          ],
        ),
      ),
    );
  }

  Container _buildPaymentContainer(bool isExactAmount, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isExactAmount ? Colors.green : Theme.of(context).colorScheme.primary, width: 1.5),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.center,
        child: Text(
          '£ $_formattedAmount',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: isExactAmount ? Colors.green : Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}

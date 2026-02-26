import 'package:flutter/material.dart';

class PaymentKeyboard extends StatelessWidget {
  final void Function(int) onDigitTap;
  final void Function() onDeleteTap;
  final void Function() onPay;
  final bool isPayEnabled;

  const PaymentKeyboard({
    super.key,
    required this.onDigitTap,
    required this.onDeleteTap,
    required this.onPay,
    required this.isPayEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildNumberRow(context, [1, 2, 3]),
            const SizedBox(height: 8),
            _buildNumberRow(context, [4, 5, 6]),
            const SizedBox(height: 8),
            _buildNumberRow(context, [7, 8, 9]),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildKey(context, child: const Icon(Icons.backspace_outlined), onTap: onDeleteTap),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildKey(
                    context,
                    child: const Text('0', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    onTap: () => onDigitTap(0),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 2,
                    child: FilledButton(
                      onPressed: isPayEnabled ? onPay : null,
                      child: const Text('Pay', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberRow(BuildContext context, List<int> digits) {
    return Row(
      children: [
        for (final d in digits) ...[
          Expanded(
            child: _buildKey(
              context,
              child: Text('$d', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              onTap: () => onDigitTap(d),
            ),
          ),
          if (d != digits.last) const SizedBox(width: 8),
        ],
      ],
    );
  }

  Widget _buildKey(BuildContext context, {required Widget child, required VoidCallback onTap}) {
    return AspectRatio(
      aspectRatio: 2,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        child: child,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:orders_interview/models/order_state.dart';
import 'package:orders_interview/models/product.dart';
import 'package:orders_interview/pages/payment_page.dart';
import 'package:orders_interview/providers/order_providers.dart';
import 'package:orders_interview/providers/product_providers.dart';
import 'package:orders_interview/shared/ui_helpers.dart';

class NewOrderPage extends ConsumerWidget {
  const NewOrderPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsProvider);
    final productsMap = ref.watch(productMapProvider);
    final order = ref.watch(orderProvider);
    final orderTotal = ref.watch(orderTotalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('New Order'), centerTitle: true),
      body: Column(
        children: [
          Expanded(child: _buildProductsList(products, order, ref)),
          _buildBottomContainer(context, orderTotal, order, productsMap),
        ],
      ),
    );
  }

  ListView _buildProductsList(List<Product> products, OrderState order, WidgetRef ref) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      separatorBuilder: (_, _) => const Divider(),
      itemBuilder: (BuildContext context, int index) {
        final product = products[index];
        final selected = order.productIds.contains(product.id);

        return InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => runAction(
            ScaffoldMessenger.of(context),
            () => ref.read(orderProvider.notifier).toggleProduct(product.id),
          ),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: selected
                  ? Theme.of(context).colorScheme.primaryContainer
                  : Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            child: ListTile(
              title: Text(
                product.name,
                style: TextStyle(fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface),
              ),
              subtitle: Text('£ ${product.price.toStringAsFixed(2)}'),
              trailing: Icon(selected ? Icons.check_circle : Icons.circle_outlined),
            ),
          ),
        );
      },
    );
  }

  Container _buildBottomContainer(
    BuildContext context,
    double orderTotal,
    OrderState order,
    Map<int, Product> products,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 8, offset: const Offset(0, -2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Order Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(
                'Total: ${orderTotal.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildProductsChips(context, products, order),
          const SizedBox(height: 8),
          SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: order.productIds.isNotEmpty
                  ? () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PaymentPage()));
                    }
                  : null,
              child: const Text('Pay'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsChips(BuildContext context, Map<int, Product> products, OrderState order) {
    if (order.productIds.isEmpty) {
      return Text('No products selected', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant));
    } else {
      return Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          for (final id in order.productIds)
            if (products[id] != null) Chip(label: Text(products[id]!.name)),
        ],
      );
    }
  }
}

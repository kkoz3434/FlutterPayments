import 'package:orders_interview/models/order_state.dart';
import 'package:orders_interview/models/product.dart';
import 'package:orders_interview/providers/product_providers.dart';
import 'package:orders_interview/repositories/order_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_providers.g.dart';

@riverpod
OrderRepository orderRepository(Ref ref) {
  return createOrderRepository();
}

@riverpod
class Order extends _$Order {
  @override
  OrderState build() {
    final repository = ref.watch(orderRepositoryProvider);
    return repository.loadCurrentOrder();
  }

  Future<void> toggleProduct(int productId) async {
    final ids = List<int>.from(state.productIds);
    if (ids.contains(productId)) {
      ids.remove(productId);
    } else {
      ids.add(productId);
    }

    state = state.copyWith(productIds: ids);

    final repository = ref.read(orderRepositoryProvider);
    await repository.saveCurrentOrder(state);
  }

  Future<void> markPaid(double amount) async {
    state = state.copyWith(isPaid: true, paidAmount: amount);

    final repository = ref.read(orderRepositoryProvider);
    await repository.saveCurrentOrder(state);

    // for demo purposes
    final newOrder = OrderState(orderId: state.orderId + 1);
    state = newOrder;
    await repository.saveCurrentOrder(newOrder);
  }
}

@riverpod
List<Product> orderProducts(Ref ref) {
  final order = ref.watch(orderProvider);
  final productsMap = ref.watch(productMapProvider);

  return order.productIds.map((id) => productsMap[id]).whereType<Product>().toList();
}

@riverpod
double orderTotal(Ref ref) {
  final selectedProducts = ref.watch(orderProductsProvider);
  return selectedProducts.fold<double>(0.0, (sum, product) => sum + product.price);
}

import 'package:hive_ce/hive.dart';
import 'package:orders_interview/models/order_state.dart';

const String orderKey = 'current_order';

class OrderRepository {
  OrderRepository(this._box);

  final Box<OrderState> _box;

  OrderState loadCurrentOrder() {
    final stored = _box.values.toList();
    if (stored.isNotEmpty) {
      return stored.reduce((a, b) => a.orderId > b.orderId ? a : b);
    }
    return OrderState();
  }

  Future<void> saveCurrentOrder(OrderState order) async {
    await _box.put(order.orderId, order);
  }
}

OrderRepository createOrderRepository() {
  final box = Hive.box<OrderState>(orderKey);
  return OrderRepository(box);
}

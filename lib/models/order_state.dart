import 'package:hive_ce/hive.dart';

part 'order_state.g.dart';

@HiveType(typeId: 1)
class OrderState {
  @HiveField(0)
  final int orderId;

  @HiveField(1)
  final List<int> productIds;

  @HiveField(2)
  final bool? isPaid;

  @HiveField(3)
  final double paidAmount;

  OrderState({this.orderId = 0, this.productIds = const [], this.isPaid = false, this.paidAmount = 0.0});

  OrderState copyWith({List<int>? productIds, bool? isPaid, double? paidAmount}) {
    return OrderState(
      productIds: productIds ?? this.productIds,
      isPaid: isPaid ?? this.isPaid,
      paidAmount: paidAmount ?? this.paidAmount,
    );
  }

  factory OrderState.fromJson(Map<dynamic, dynamic> json) {
    final rawIds = json['productIds'] as List<dynamic>? ?? <dynamic>[];
    return OrderState(
      productIds: rawIds.map((e) => e as int).toList(),
      isPaid: (json['isPaid'] as bool?) ?? false,
      paidAmount: (json['paidAmount'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

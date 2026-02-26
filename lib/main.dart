import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:orders_interview/models/order_state.dart';
import 'package:orders_interview/models/product.dart';
import 'package:orders_interview/pages/new_order_page.dart';
import 'package:orders_interview/repositories/order_repository.dart';
import 'package:orders_interview/repositories/product_repository.dart';

Future<bool> initializeHive() async {
  Hive.registerAdapter(OrderStateAdapter());
  Hive.registerAdapter(ProductAdapter());

  await Hive.openBox<OrderState>(orderKey);
  await Hive.openBox<Product>(productsKey);

  return true;
}

void main() async {
  final dbInitialized = await initializeHive();

  if (dbInitialized) {
    runApp(const ProviderScope(child: MainApp()));
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Order demo', home: const NewOrderPage());
  }
}

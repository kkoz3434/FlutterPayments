import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:orders_interview/models/product.dart';
import 'package:orders_interview/repositories/product_repository.dart';

part 'product_providers.g.dart';

@riverpod
ProductRepository productRepository(Ref ref) {
  return createProductRepository();
}

@riverpod
List<Product> products(Ref ref) {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getAll();
}

@riverpod
Map<int, Product> productMap(Ref ref) {
  final products = ref.watch(productsProvider);
  return {for (final p in products) p.id: p};
}

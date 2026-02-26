import 'package:hive_ce/hive.dart';
import 'package:orders_interview/models/product.dart';

const String productsKey = 'products';

class ProductRepository {
  ProductRepository(this._box);

  final Box<Product> _box;

  Future<void> seedIfEmpty() async {
    final stored = _box.values.toList();

    if (stored.isNotEmpty) {
      return;
    }
    final map = {for (final product in mockProducts) product.id: product};
    await _box.putAll(map);
  }

  List<Product> getAll() {
    final stored = _box.values.toList();
    return stored.isNotEmpty ? stored : [];
  }
}

ProductRepository createProductRepository() {
  final box = Hive.box<Product>(productsKey);
  final repo = ProductRepository(box);
  repo.seedIfEmpty();
  return repo;
}

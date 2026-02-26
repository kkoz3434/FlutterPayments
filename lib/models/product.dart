import 'package:hive_ce/hive.dart';

part 'product.g.dart';

@HiveType(typeId: 0)
class Product {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final double price;

  const Product({required this.id, required this.name, required this.price});
}

const List<Product> mockProducts = [
  Product(id: 1, name: 'Coffee', price: 3.50),
  Product(id: 2, name: 'Sandwich', price: 7.25),
  Product(id: 3, name: 'Salad', price: 6.80),
  Product(id: 4, name: 'Cake', price: 4.10),
  Product(id: 5, name: 'Pepsi', price: 3.99),
  Product(id: 6, name: 'Juice', price: 4.50),
  Product(id: 7, name: 'Apple', price: 0.50),
];

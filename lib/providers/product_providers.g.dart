// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productRepository)
final productRepositoryProvider = ProductRepositoryProvider._();

final class ProductRepositoryProvider
    extends $FunctionalProvider<ProductRepository, ProductRepository, ProductRepository>
    with $Provider<ProductRepository> {
  ProductRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProductRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ProductRepository create(Ref ref) {
    return productRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ProductRepository>(value));
  }
}

String _$productRepositoryHash() => r'bc8263dd4da671a36212263c5dacb9b0cdeb12b0';

@ProviderFor(products)
final productsProvider = ProductsProvider._();

final class ProductsProvider extends $FunctionalProvider<List<Product>, List<Product>, List<Product>>
    with $Provider<List<Product>> {
  ProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productsHash();

  @$internal
  @override
  $ProviderElement<List<Product>> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  List<Product> create(Ref ref) {
    return products(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Product> value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<List<Product>>(value));
  }
}

String _$productsHash() => r'f6204dd94de383d190a6fb512026c1cd71e76ed1';

@ProviderFor(productMap)
final productMapProvider = ProductMapProvider._();

final class ProductMapProvider extends $FunctionalProvider<Map<int, Product>, Map<int, Product>, Map<int, Product>>
    with $Provider<Map<int, Product>> {
  ProductMapProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productMapProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productMapHash();

  @$internal
  @override
  $ProviderElement<Map<int, Product>> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  Map<int, Product> create(Ref ref) {
    return productMap(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<int, Product> value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<Map<int, Product>>(value));
  }
}

String _$productMapHash() => r'96caa1a0d3e9b6b7cbd5f2f5f75ab05b8bc7c8c1';

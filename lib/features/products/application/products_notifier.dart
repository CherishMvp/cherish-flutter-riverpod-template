import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cherish_flutter_riverpod_template/core/network/dio_client.dart';
import 'package:cherish_flutter_riverpod_template/features/products/data/products_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/products/domain/product_model.dart';

part 'products_notifier.g.dart';

@riverpod
ProductsRepository productsRepository(ProductsRepositoryRef ref) {
  return ProductsRepository(ref.watch(dioProvider));
}

@riverpod
class ProductsNotifier extends _$ProductsNotifier {
  @override
  Future<List<ProductModel>> build() {
    return ref.read(productsRepositoryProvider).getProducts();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

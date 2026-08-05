import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/features/products/data/products_repository.dart';

class MockDio extends Mock implements Dio {}

void main() {
  test('loads products from the public endpoint', () async {
    final dio = MockDio();
    when(
      () => dio.get<dynamic>('/products', options: any(named: 'options')),
    ).thenAnswer(
      (_) async => Response<dynamic>(
        requestOptions: RequestOptions(path: '/products'),
        data: {
          'code': 200,
          'message': 'success',
          'data': [
            {'id': 1, 'name': 'Product one', 'price': 12.5},
            {'id': 2, 'name': 'Product two', 'price': 99},
          ],
        },
      ),
    );

    final products = await ProductsRepository(dio).getProducts();

    expect(products.map((product) => product.id), [1, 2]);
    expect(products.first.price, 12.5);
    final options =
        verify(
              () => dio.get<dynamic>(
                '/products',
                options: captureAny(named: 'options'),
              ),
            ).captured.single
            as Options;
    expect(options.extra?[AuthInterceptor.skipAuth], true);
  });
}

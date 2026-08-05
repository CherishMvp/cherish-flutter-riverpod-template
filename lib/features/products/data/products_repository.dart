import 'package:dio/dio.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/network/api_response.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/app_logger.dart';
import 'package:cherish_flutter_riverpod_template/features/products/domain/product_model.dart';

class ProductsRepository {
  const ProductsRepository(this._dio);

  final Dio _dio;

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _dio.get<dynamic>(
        '/products',
        options: Options(extra: const {AuthInterceptor.skipAuth: true}),
      );
      final data = ApiResponseParser.unwrapData<List<dynamic>>(response.data);
      return data
          .map(
            (item) =>
                ProductModel.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList(growable: false);
    } on DioException catch (error, stackTrace) {
      final exception = ApiException.fromDioException(error);
      AppLogger.e(
        'Product request failed',
        error: exception,
        stackTrace: stackTrace,
      );
      throw exception;
    }
  }
}

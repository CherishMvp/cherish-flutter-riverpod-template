import 'package:dio/dio.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/network/api_response.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/app_logger.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/domain/payment_order.dart';

abstract interface class PaymentOrdersRepositoryContract {
  Future<PaymentOrderPage> getOrders({int page = 1, int pageSize = 20});
}

class PaymentOrdersRepository implements PaymentOrdersRepositoryContract {
  const PaymentOrdersRepository(this._dio);

  final Dio _dio;

  @override
  Future<PaymentOrderPage> getOrders({int page = 1, int pageSize = 20}) async {
    try {
      final response = await _dio.get<dynamic>(
        '/payments/orders',
        queryParameters: {'page': page, 'pageSize': pageSize},
        options: Options(extra: const {AuthInterceptor.skipAuth: false}),
      );
      final data = ApiResponseParser.unwrapData<Map<String, dynamic>>(
        response.data,
      );
      return PaymentOrderPage.fromJson(data);
    } on DioException catch (error, stackTrace) {
      final exception = ApiException.fromDioException(error);
      AppLogger.e(
        'Payment orders request failed',
        error: exception,
        stackTrace: stackTrace,
      );
      throw exception;
    }
  }
}

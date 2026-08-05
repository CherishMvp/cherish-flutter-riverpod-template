import 'package:dio/dio.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/network/api_response.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/app_logger.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/domain/mock_payment_order.dart';

abstract interface class MockPaymentRepositoryContract {
  Future<MockPaymentOrder> createOrder({required String productId});

  Future<MockPaymentOrder> payOrder(
    String outTradeNo, {
    required String outcome,
    int? amount,
    String? currency,
  });
}

class MockPaymentRepository implements MockPaymentRepositoryContract {
  const MockPaymentRepository(this._dio);

  final Dio _dio;

  @override
  Future<MockPaymentOrder> createOrder({required String productId}) async {
    try {
      final response = await _dio.post<dynamic>(
        '/payments/mock/create',
        data: {'productId': productId},
        options: Options(extra: const {AuthInterceptor.skipAuth: false}),
      );
      return MockPaymentOrder.fromJson(
        Map<String, dynamic>.from(ApiResponseParser.unwrapData(response.data)),
      );
    } on DioException catch (error, stackTrace) {
      final exception = ApiException.fromDioException(error);
      AppLogger.e('Mock payment order creation failed', error: exception, stackTrace: stackTrace);
      throw exception;
    }
  }

  @override
  Future<MockPaymentOrder> payOrder(
    String outTradeNo, {
    required String outcome,
    int? amount,
    String? currency,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        '/payments/mock/pay/$outTradeNo',
        data: {
          'outcome': outcome,
          if (amount != null) 'amount': amount,
          if (currency != null) 'currency': currency,
        },
        options: Options(extra: const {AuthInterceptor.skipAuth: false}),
      );
      return MockPaymentOrder.fromJson(
        Map<String, dynamic>.from(ApiResponseParser.unwrapData(response.data)),
      );
    } on DioException catch (error, stackTrace) {
      final exception = ApiException.fromDioException(error);
      AppLogger.e('Mock payment execution failed', error: exception, stackTrace: stackTrace);
      throw exception;
    }
  }
}

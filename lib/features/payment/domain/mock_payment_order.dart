import 'package:freezed_annotation/freezed_annotation.dart';

part 'mock_payment_order.freezed.dart';
part 'mock_payment_order.g.dart';

@freezed
class MockPaymentOrder with _$MockPaymentOrder {
  const factory MockPaymentOrder({
    required int id,
    required String outTradeNo,
    required String productId,
    required int amount,
    required String currency,
    required String status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _MockPaymentOrder;

  factory MockPaymentOrder.fromJson(Map<String, dynamic> json) =>
      _$MockPaymentOrderFromJson(json);
}

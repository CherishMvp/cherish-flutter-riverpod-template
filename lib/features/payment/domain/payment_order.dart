import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_order.freezed.dart';
part 'payment_order.g.dart';

@freezed
class PaymentOrder with _$PaymentOrder {
  const factory PaymentOrder({
    required int id,
    required String outTradeNo,
    required int userId,
    required String serviceType,
    required String productId,
    String? transactionId,
    required int amount,
    required String currency,
    required String status,
    required bool alreadyProcessed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PaymentOrder;

  factory PaymentOrder.fromJson(Map<String, dynamic> json) =>
      _$PaymentOrderFromJson(json);
}

@freezed
class PaymentOrderPage with _$PaymentOrderPage {
  const factory PaymentOrderPage({
    required List<PaymentOrder> items,
    required int page,
    required int pageSize,
    required int total,
    required int totalPages,
  }) = _PaymentOrderPage;

  factory PaymentOrderPage.fromJson(Map<String, dynamic> json) =>
      _$PaymentOrderPageFromJson(json);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_payment_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MockPaymentOrderImpl _$$MockPaymentOrderImplFromJson(
        Map<String, dynamic> json) =>
    _$MockPaymentOrderImpl(
      id: (json['id'] as num).toInt(),
      outTradeNo: json['outTradeNo'] as String,
      productId: json['productId'] as String,
      amount: (json['amount'] as num).toInt(),
      currency: json['currency'] as String,
      status: json['status'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$MockPaymentOrderImplToJson(
        _$MockPaymentOrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'outTradeNo': instance.outTradeNo,
      'productId': instance.productId,
      'amount': instance.amount,
      'currency': instance.currency,
      'status': instance.status,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

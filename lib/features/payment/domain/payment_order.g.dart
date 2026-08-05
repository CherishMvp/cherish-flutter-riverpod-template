// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentOrderImpl _$$PaymentOrderImplFromJson(Map<String, dynamic> json) =>
    _$PaymentOrderImpl(
      id: (json['id'] as num).toInt(),
      outTradeNo: json['outTradeNo'] as String,
      userId: (json['userId'] as num).toInt(),
      serviceType: json['serviceType'] as String,
      productId: json['productId'] as String,
      transactionId: json['transactionId'] as String?,
      amount: (json['amount'] as num).toInt(),
      currency: json['currency'] as String,
      status: json['status'] as String,
      alreadyProcessed: json['alreadyProcessed'] as bool,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$PaymentOrderImplToJson(_$PaymentOrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'outTradeNo': instance.outTradeNo,
      'userId': instance.userId,
      'serviceType': instance.serviceType,
      'productId': instance.productId,
      'transactionId': instance.transactionId,
      'amount': instance.amount,
      'currency': instance.currency,
      'status': instance.status,
      'alreadyProcessed': instance.alreadyProcessed,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$PaymentOrderPageImpl _$$PaymentOrderPageImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentOrderPageImpl(
      items: (json['items'] as List<dynamic>)
          .map((e) => PaymentOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$$PaymentOrderPageImplToJson(
        _$PaymentOrderPageImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
      'totalPages': instance.totalPages,
    };

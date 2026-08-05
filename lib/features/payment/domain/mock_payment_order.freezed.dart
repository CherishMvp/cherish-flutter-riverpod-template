// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mock_payment_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MockPaymentOrder _$MockPaymentOrderFromJson(Map<String, dynamic> json) {
  return _MockPaymentOrder.fromJson(json);
}

/// @nodoc
mixin _$MockPaymentOrder {
  int get id => throw _privateConstructorUsedError;
  String get outTradeNo => throw _privateConstructorUsedError;
  String get productId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MockPaymentOrderCopyWith<MockPaymentOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MockPaymentOrderCopyWith<$Res> {
  factory $MockPaymentOrderCopyWith(
          MockPaymentOrder value, $Res Function(MockPaymentOrder) then) =
      _$MockPaymentOrderCopyWithImpl<$Res, MockPaymentOrder>;
  @useResult
  $Res call(
      {int id,
      String outTradeNo,
      String productId,
      int amount,
      String currency,
      String status,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$MockPaymentOrderCopyWithImpl<$Res, $Val extends MockPaymentOrder>
    implements $MockPaymentOrderCopyWith<$Res> {
  _$MockPaymentOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? outTradeNo = null,
    Object? productId = null,
    Object? amount = null,
    Object? currency = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      outTradeNo: null == outTradeNo
          ? _value.outTradeNo
          : outTradeNo // ignore: cast_nullable_to_non_nullable
              as String,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MockPaymentOrderImplCopyWith<$Res>
    implements $MockPaymentOrderCopyWith<$Res> {
  factory _$$MockPaymentOrderImplCopyWith(_$MockPaymentOrderImpl value,
          $Res Function(_$MockPaymentOrderImpl) then) =
      __$$MockPaymentOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String outTradeNo,
      String productId,
      int amount,
      String currency,
      String status,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$MockPaymentOrderImplCopyWithImpl<$Res>
    extends _$MockPaymentOrderCopyWithImpl<$Res, _$MockPaymentOrderImpl>
    implements _$$MockPaymentOrderImplCopyWith<$Res> {
  __$$MockPaymentOrderImplCopyWithImpl(_$MockPaymentOrderImpl _value,
      $Res Function(_$MockPaymentOrderImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? outTradeNo = null,
    Object? productId = null,
    Object? amount = null,
    Object? currency = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$MockPaymentOrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      outTradeNo: null == outTradeNo
          ? _value.outTradeNo
          : outTradeNo // ignore: cast_nullable_to_non_nullable
              as String,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MockPaymentOrderImpl implements _MockPaymentOrder {
  const _$MockPaymentOrderImpl(
      {required this.id,
      required this.outTradeNo,
      required this.productId,
      required this.amount,
      required this.currency,
      required this.status,
      this.createdAt,
      this.updatedAt});

  factory _$MockPaymentOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$MockPaymentOrderImplFromJson(json);

  @override
  final int id;
  @override
  final String outTradeNo;
  @override
  final String productId;
  @override
  final int amount;
  @override
  final String currency;
  @override
  final String status;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MockPaymentOrder(id: $id, outTradeNo: $outTradeNo, productId: $productId, amount: $amount, currency: $currency, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MockPaymentOrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.outTradeNo, outTradeNo) ||
                other.outTradeNo == outTradeNo) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, outTradeNo, productId,
      amount, currency, status, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MockPaymentOrderImplCopyWith<_$MockPaymentOrderImpl> get copyWith =>
      __$$MockPaymentOrderImplCopyWithImpl<_$MockPaymentOrderImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MockPaymentOrderImplToJson(
      this,
    );
  }
}

abstract class _MockPaymentOrder implements MockPaymentOrder {
  const factory _MockPaymentOrder(
      {required final int id,
      required final String outTradeNo,
      required final String productId,
      required final int amount,
      required final String currency,
      required final String status,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$MockPaymentOrderImpl;

  factory _MockPaymentOrder.fromJson(Map<String, dynamic> json) =
      _$MockPaymentOrderImpl.fromJson;

  @override
  int get id;
  @override
  String get outTradeNo;
  @override
  String get productId;
  @override
  int get amount;
  @override
  String get currency;
  @override
  String get status;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$MockPaymentOrderImplCopyWith<_$MockPaymentOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

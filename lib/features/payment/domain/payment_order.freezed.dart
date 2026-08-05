// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PaymentOrder _$PaymentOrderFromJson(Map<String, dynamic> json) {
  return _PaymentOrder.fromJson(json);
}

/// @nodoc
mixin _$PaymentOrder {
  int get id => throw _privateConstructorUsedError;
  String get outTradeNo => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  String get serviceType => throw _privateConstructorUsedError;
  String get productId => throw _privateConstructorUsedError;
  String? get transactionId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  bool get alreadyProcessed => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaymentOrderCopyWith<PaymentOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentOrderCopyWith<$Res> {
  factory $PaymentOrderCopyWith(
          PaymentOrder value, $Res Function(PaymentOrder) then) =
      _$PaymentOrderCopyWithImpl<$Res, PaymentOrder>;
  @useResult
  $Res call(
      {int id,
      String outTradeNo,
      int userId,
      String serviceType,
      String productId,
      String? transactionId,
      int amount,
      String currency,
      String status,
      bool alreadyProcessed,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$PaymentOrderCopyWithImpl<$Res, $Val extends PaymentOrder>
    implements $PaymentOrderCopyWith<$Res> {
  _$PaymentOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? outTradeNo = null,
    Object? userId = null,
    Object? serviceType = null,
    Object? productId = null,
    Object? transactionId = freezed,
    Object? amount = null,
    Object? currency = null,
    Object? status = null,
    Object? alreadyProcessed = null,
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
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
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
      alreadyProcessed: null == alreadyProcessed
          ? _value.alreadyProcessed
          : alreadyProcessed // ignore: cast_nullable_to_non_nullable
              as bool,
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
abstract class _$$PaymentOrderImplCopyWith<$Res>
    implements $PaymentOrderCopyWith<$Res> {
  factory _$$PaymentOrderImplCopyWith(
          _$PaymentOrderImpl value, $Res Function(_$PaymentOrderImpl) then) =
      __$$PaymentOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String outTradeNo,
      int userId,
      String serviceType,
      String productId,
      String? transactionId,
      int amount,
      String currency,
      String status,
      bool alreadyProcessed,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$PaymentOrderImplCopyWithImpl<$Res>
    extends _$PaymentOrderCopyWithImpl<$Res, _$PaymentOrderImpl>
    implements _$$PaymentOrderImplCopyWith<$Res> {
  __$$PaymentOrderImplCopyWithImpl(
      _$PaymentOrderImpl _value, $Res Function(_$PaymentOrderImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? outTradeNo = null,
    Object? userId = null,
    Object? serviceType = null,
    Object? productId = null,
    Object? transactionId = freezed,
    Object? amount = null,
    Object? currency = null,
    Object? status = null,
    Object? alreadyProcessed = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$PaymentOrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      outTradeNo: null == outTradeNo
          ? _value.outTradeNo
          : outTradeNo // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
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
      alreadyProcessed: null == alreadyProcessed
          ? _value.alreadyProcessed
          : alreadyProcessed // ignore: cast_nullable_to_non_nullable
              as bool,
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
class _$PaymentOrderImpl implements _PaymentOrder {
  const _$PaymentOrderImpl(
      {required this.id,
      required this.outTradeNo,
      required this.userId,
      required this.serviceType,
      required this.productId,
      this.transactionId,
      required this.amount,
      required this.currency,
      required this.status,
      required this.alreadyProcessed,
      this.createdAt,
      this.updatedAt});

  factory _$PaymentOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentOrderImplFromJson(json);

  @override
  final int id;
  @override
  final String outTradeNo;
  @override
  final int userId;
  @override
  final String serviceType;
  @override
  final String productId;
  @override
  final String? transactionId;
  @override
  final int amount;
  @override
  final String currency;
  @override
  final String status;
  @override
  final bool alreadyProcessed;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PaymentOrder(id: $id, outTradeNo: $outTradeNo, userId: $userId, serviceType: $serviceType, productId: $productId, transactionId: $transactionId, amount: $amount, currency: $currency, status: $status, alreadyProcessed: $alreadyProcessed, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentOrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.outTradeNo, outTradeNo) ||
                other.outTradeNo == outTradeNo) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.alreadyProcessed, alreadyProcessed) ||
                other.alreadyProcessed == alreadyProcessed) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      outTradeNo,
      userId,
      serviceType,
      productId,
      transactionId,
      amount,
      currency,
      status,
      alreadyProcessed,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentOrderImplCopyWith<_$PaymentOrderImpl> get copyWith =>
      __$$PaymentOrderImplCopyWithImpl<_$PaymentOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentOrderImplToJson(
      this,
    );
  }
}

abstract class _PaymentOrder implements PaymentOrder {
  const factory _PaymentOrder(
      {required final int id,
      required final String outTradeNo,
      required final int userId,
      required final String serviceType,
      required final String productId,
      final String? transactionId,
      required final int amount,
      required final String currency,
      required final String status,
      required final bool alreadyProcessed,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$PaymentOrderImpl;

  factory _PaymentOrder.fromJson(Map<String, dynamic> json) =
      _$PaymentOrderImpl.fromJson;

  @override
  int get id;
  @override
  String get outTradeNo;
  @override
  int get userId;
  @override
  String get serviceType;
  @override
  String get productId;
  @override
  String? get transactionId;
  @override
  int get amount;
  @override
  String get currency;
  @override
  String get status;
  @override
  bool get alreadyProcessed;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$PaymentOrderImplCopyWith<_$PaymentOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentOrderPage _$PaymentOrderPageFromJson(Map<String, dynamic> json) {
  return _PaymentOrderPage.fromJson(json);
}

/// @nodoc
mixin _$PaymentOrderPage {
  List<PaymentOrder> get items => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PaymentOrderPageCopyWith<PaymentOrderPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentOrderPageCopyWith<$Res> {
  factory $PaymentOrderPageCopyWith(
          PaymentOrderPage value, $Res Function(PaymentOrderPage) then) =
      _$PaymentOrderPageCopyWithImpl<$Res, PaymentOrderPage>;
  @useResult
  $Res call(
      {List<PaymentOrder> items,
      int page,
      int pageSize,
      int total,
      int totalPages});
}

/// @nodoc
class _$PaymentOrderPageCopyWithImpl<$Res, $Val extends PaymentOrderPage>
    implements $PaymentOrderPageCopyWith<$Res> {
  _$PaymentOrderPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
    Object? totalPages = null,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PaymentOrder>,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentOrderPageImplCopyWith<$Res>
    implements $PaymentOrderPageCopyWith<$Res> {
  factory _$$PaymentOrderPageImplCopyWith(_$PaymentOrderPageImpl value,
          $Res Function(_$PaymentOrderPageImpl) then) =
      __$$PaymentOrderPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<PaymentOrder> items,
      int page,
      int pageSize,
      int total,
      int totalPages});
}

/// @nodoc
class __$$PaymentOrderPageImplCopyWithImpl<$Res>
    extends _$PaymentOrderPageCopyWithImpl<$Res, _$PaymentOrderPageImpl>
    implements _$$PaymentOrderPageImplCopyWith<$Res> {
  __$$PaymentOrderPageImplCopyWithImpl(_$PaymentOrderPageImpl _value,
      $Res Function(_$PaymentOrderPageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
    Object? totalPages = null,
  }) {
    return _then(_$PaymentOrderPageImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PaymentOrder>,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentOrderPageImpl implements _PaymentOrderPage {
  const _$PaymentOrderPageImpl(
      {required final List<PaymentOrder> items,
      required this.page,
      required this.pageSize,
      required this.total,
      required this.totalPages})
      : _items = items;

  factory _$PaymentOrderPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentOrderPageImplFromJson(json);

  final List<PaymentOrder> _items;
  @override
  List<PaymentOrder> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int page;
  @override
  final int pageSize;
  @override
  final int total;
  @override
  final int totalPages;

  @override
  String toString() {
    return 'PaymentOrderPage(items: $items, page: $page, pageSize: $pageSize, total: $total, totalPages: $totalPages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentOrderPageImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      page,
      pageSize,
      total,
      totalPages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentOrderPageImplCopyWith<_$PaymentOrderPageImpl> get copyWith =>
      __$$PaymentOrderPageImplCopyWithImpl<_$PaymentOrderPageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentOrderPageImplToJson(
      this,
    );
  }
}

abstract class _PaymentOrderPage implements PaymentOrderPage {
  const factory _PaymentOrderPage(
      {required final List<PaymentOrder> items,
      required final int page,
      required final int pageSize,
      required final int total,
      required final int totalPages}) = _$PaymentOrderPageImpl;

  factory _PaymentOrderPage.fromJson(Map<String, dynamic> json) =
      _$PaymentOrderPageImpl.fromJson;

  @override
  List<PaymentOrder> get items;
  @override
  int get page;
  @override
  int get pageSize;
  @override
  int get total;
  @override
  int get totalPages;
  @override
  @JsonKey(ignore: true)
  _$$PaymentOrderPageImplCopyWith<_$PaymentOrderPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

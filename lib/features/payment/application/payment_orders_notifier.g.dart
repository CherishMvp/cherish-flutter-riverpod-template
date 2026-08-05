// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_orders_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$paymentOrdersRepositoryHash() =>
    r'ac25427c5b638579371c2c2fd8e9c03fcf9cfa87';

/// See also [paymentOrdersRepository].
@ProviderFor(paymentOrdersRepository)
final paymentOrdersRepositoryProvider =
    AutoDisposeProvider<PaymentOrdersRepositoryContract>.internal(
  paymentOrdersRepository,
  name: r'paymentOrdersRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$paymentOrdersRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PaymentOrdersRepositoryRef
    = AutoDisposeProviderRef<PaymentOrdersRepositoryContract>;
String _$paymentOrdersNotifierHash() =>
    r'a75dd7992105fe5ed4b179f2b4d64582ab876029';

/// See also [PaymentOrdersNotifier].
@ProviderFor(PaymentOrdersNotifier)
final paymentOrdersNotifierProvider = AutoDisposeAsyncNotifierProvider<
    PaymentOrdersNotifier, PaymentOrderPage>.internal(
  PaymentOrdersNotifier.new,
  name: r'paymentOrdersNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$paymentOrdersNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PaymentOrdersNotifier = AutoDisposeAsyncNotifier<PaymentOrderPage>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member

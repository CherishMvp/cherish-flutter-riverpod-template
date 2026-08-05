// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_payment_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mockPaymentRepositoryHash() =>
    r'06c5e6252c3b00d4347678f61fc94a3209073fe5';

/// See also [mockPaymentRepository].
@ProviderFor(mockPaymentRepository)
final mockPaymentRepositoryProvider =
    AutoDisposeProvider<MockPaymentRepositoryContract>.internal(
  mockPaymentRepository,
  name: r'mockPaymentRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mockPaymentRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef MockPaymentRepositoryRef
    = AutoDisposeProviderRef<MockPaymentRepositoryContract>;
String _$mockPaymentNotifierHash() =>
    r'943b581260389f6a2e930ec2343c024f54390981';

/// See also [MockPaymentNotifier].
@ProviderFor(MockPaymentNotifier)
final mockPaymentNotifierProvider = AutoDisposeAsyncNotifierProvider<
    MockPaymentNotifier, MockPaymentOrder?>.internal(
  MockPaymentNotifier.new,
  name: r'mockPaymentNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mockPaymentNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MockPaymentNotifier = AutoDisposeAsyncNotifier<MockPaymentOrder?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member

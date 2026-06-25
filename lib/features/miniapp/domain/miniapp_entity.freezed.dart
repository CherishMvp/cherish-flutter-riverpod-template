// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'miniapp_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MiniAppEntity _$MiniAppEntityFromJson(Map<String, dynamic> json) {
  return _MiniAppEntity.fromJson(json);
}

/// @nodoc
mixin _$MiniAppEntity {
  String get appId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get version => throw _privateConstructorUsedError;
  String get localPath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MiniAppEntityCopyWith<MiniAppEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MiniAppEntityCopyWith<$Res> {
  factory $MiniAppEntityCopyWith(
          MiniAppEntity value, $Res Function(MiniAppEntity) then) =
      _$MiniAppEntityCopyWithImpl<$Res, MiniAppEntity>;
  @useResult
  $Res call({String appId, String name, String version, String localPath});
}

/// @nodoc
class _$MiniAppEntityCopyWithImpl<$Res, $Val extends MiniAppEntity>
    implements $MiniAppEntityCopyWith<$Res> {
  _$MiniAppEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appId = null,
    Object? name = null,
    Object? version = null,
    Object? localPath = null,
  }) {
    return _then(_value.copyWith(
      appId: null == appId
          ? _value.appId
          : appId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as String,
      localPath: null == localPath
          ? _value.localPath
          : localPath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MiniAppEntityImplCopyWith<$Res>
    implements $MiniAppEntityCopyWith<$Res> {
  factory _$$MiniAppEntityImplCopyWith(
          _$MiniAppEntityImpl value, $Res Function(_$MiniAppEntityImpl) then) =
      __$$MiniAppEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String appId, String name, String version, String localPath});
}

/// @nodoc
class __$$MiniAppEntityImplCopyWithImpl<$Res>
    extends _$MiniAppEntityCopyWithImpl<$Res, _$MiniAppEntityImpl>
    implements _$$MiniAppEntityImplCopyWith<$Res> {
  __$$MiniAppEntityImplCopyWithImpl(
      _$MiniAppEntityImpl _value, $Res Function(_$MiniAppEntityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appId = null,
    Object? name = null,
    Object? version = null,
    Object? localPath = null,
  }) {
    return _then(_$MiniAppEntityImpl(
      appId: null == appId
          ? _value.appId
          : appId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as String,
      localPath: null == localPath
          ? _value.localPath
          : localPath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MiniAppEntityImpl implements _MiniAppEntity {
  const _$MiniAppEntityImpl(
      {required this.appId,
      required this.name,
      required this.version,
      required this.localPath});

  factory _$MiniAppEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MiniAppEntityImplFromJson(json);

  @override
  final String appId;
  @override
  final String name;
  @override
  final String version;
  @override
  final String localPath;

  @override
  String toString() {
    return 'MiniAppEntity(appId: $appId, name: $name, version: $version, localPath: $localPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MiniAppEntityImpl &&
            (identical(other.appId, appId) || other.appId == appId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.localPath, localPath) ||
                other.localPath == localPath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, appId, name, version, localPath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MiniAppEntityImplCopyWith<_$MiniAppEntityImpl> get copyWith =>
      __$$MiniAppEntityImplCopyWithImpl<_$MiniAppEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MiniAppEntityImplToJson(
      this,
    );
  }
}

abstract class _MiniAppEntity implements MiniAppEntity {
  const factory _MiniAppEntity(
      {required final String appId,
      required final String name,
      required final String version,
      required final String localPath}) = _$MiniAppEntityImpl;

  factory _MiniAppEntity.fromJson(Map<String, dynamic> json) =
      _$MiniAppEntityImpl.fromJson;

  @override
  String get appId;
  @override
  String get name;
  @override
  String get version;
  @override
  String get localPath;
  @override
  @JsonKey(ignore: true)
  _$$MiniAppEntityImplCopyWith<_$MiniAppEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

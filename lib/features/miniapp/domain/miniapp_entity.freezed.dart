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
  String? get description => throw _privateConstructorUsedError;
  String? get iconUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'active_version')
  String get activeVersion => throw _privateConstructorUsedError;
  int get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'install_time')
  int get installTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_used_time')
  int? get lastUsedTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'extra_config')
  String? get extraConfig => throw _privateConstructorUsedError;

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
  $Res call(
      {String appId,
      String name,
      String? description,
      String? iconUrl,
      @JsonKey(name: 'active_version') String activeVersion,
      int status,
      @JsonKey(name: 'install_time') int installTime,
      @JsonKey(name: 'last_used_time') int? lastUsedTime,
      @JsonKey(name: 'extra_config') String? extraConfig});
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
    Object? description = freezed,
    Object? iconUrl = freezed,
    Object? activeVersion = null,
    Object? status = null,
    Object? installTime = null,
    Object? lastUsedTime = freezed,
    Object? extraConfig = freezed,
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
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      iconUrl: freezed == iconUrl
          ? _value.iconUrl
          : iconUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      activeVersion: null == activeVersion
          ? _value.activeVersion
          : activeVersion // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      installTime: null == installTime
          ? _value.installTime
          : installTime // ignore: cast_nullable_to_non_nullable
              as int,
      lastUsedTime: freezed == lastUsedTime
          ? _value.lastUsedTime
          : lastUsedTime // ignore: cast_nullable_to_non_nullable
              as int?,
      extraConfig: freezed == extraConfig
          ? _value.extraConfig
          : extraConfig // ignore: cast_nullable_to_non_nullable
              as String?,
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
  $Res call(
      {String appId,
      String name,
      String? description,
      String? iconUrl,
      @JsonKey(name: 'active_version') String activeVersion,
      int status,
      @JsonKey(name: 'install_time') int installTime,
      @JsonKey(name: 'last_used_time') int? lastUsedTime,
      @JsonKey(name: 'extra_config') String? extraConfig});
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
    Object? description = freezed,
    Object? iconUrl = freezed,
    Object? activeVersion = null,
    Object? status = null,
    Object? installTime = null,
    Object? lastUsedTime = freezed,
    Object? extraConfig = freezed,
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
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      iconUrl: freezed == iconUrl
          ? _value.iconUrl
          : iconUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      activeVersion: null == activeVersion
          ? _value.activeVersion
          : activeVersion // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      installTime: null == installTime
          ? _value.installTime
          : installTime // ignore: cast_nullable_to_non_nullable
              as int,
      lastUsedTime: freezed == lastUsedTime
          ? _value.lastUsedTime
          : lastUsedTime // ignore: cast_nullable_to_non_nullable
              as int?,
      extraConfig: freezed == extraConfig
          ? _value.extraConfig
          : extraConfig // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MiniAppEntityImpl implements _MiniAppEntity {
  const _$MiniAppEntityImpl(
      {required this.appId,
      required this.name,
      this.description,
      this.iconUrl,
      @JsonKey(name: 'active_version') required this.activeVersion,
      this.status = 1,
      @JsonKey(name: 'install_time') required this.installTime,
      @JsonKey(name: 'last_used_time') this.lastUsedTime,
      @JsonKey(name: 'extra_config') this.extraConfig});

  factory _$MiniAppEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$MiniAppEntityImplFromJson(json);

  @override
  final String appId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String? iconUrl;
  @override
  @JsonKey(name: 'active_version')
  final String activeVersion;
  @override
  @JsonKey()
  final int status;
  @override
  @JsonKey(name: 'install_time')
  final int installTime;
  @override
  @JsonKey(name: 'last_used_time')
  final int? lastUsedTime;
  @override
  @JsonKey(name: 'extra_config')
  final String? extraConfig;

  @override
  String toString() {
    return 'MiniAppEntity(appId: $appId, name: $name, description: $description, iconUrl: $iconUrl, activeVersion: $activeVersion, status: $status, installTime: $installTime, lastUsedTime: $lastUsedTime, extraConfig: $extraConfig)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MiniAppEntityImpl &&
            (identical(other.appId, appId) || other.appId == appId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl) &&
            (identical(other.activeVersion, activeVersion) ||
                other.activeVersion == activeVersion) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.installTime, installTime) ||
                other.installTime == installTime) &&
            (identical(other.lastUsedTime, lastUsedTime) ||
                other.lastUsedTime == lastUsedTime) &&
            (identical(other.extraConfig, extraConfig) ||
                other.extraConfig == extraConfig));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, appId, name, description,
      iconUrl, activeVersion, status, installTime, lastUsedTime, extraConfig);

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
          final String? description,
          final String? iconUrl,
          @JsonKey(name: 'active_version') required final String activeVersion,
          final int status,
          @JsonKey(name: 'install_time') required final int installTime,
          @JsonKey(name: 'last_used_time') final int? lastUsedTime,
          @JsonKey(name: 'extra_config') final String? extraConfig}) =
      _$MiniAppEntityImpl;

  factory _MiniAppEntity.fromJson(Map<String, dynamic> json) =
      _$MiniAppEntityImpl.fromJson;

  @override
  String get appId;
  @override
  String get name;
  @override
  String? get description;
  @override
  String? get iconUrl;
  @override
  @JsonKey(name: 'active_version')
  String get activeVersion;
  @override
  int get status;
  @override
  @JsonKey(name: 'install_time')
  int get installTime;
  @override
  @JsonKey(name: 'last_used_time')
  int? get lastUsedTime;
  @override
  @JsonKey(name: 'extra_config')
  String? get extraConfig;
  @override
  @JsonKey(ignore: true)
  _$$MiniAppEntityImplCopyWith<_$MiniAppEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ambience.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Ambience _$AmbienceFromJson(Map<String, dynamic> json) {
  return _Ambience.fromJson(json);
}

/// @nodoc
mixin _$Ambience {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get tag => throw _privateConstructorUsedError;
  int get durationSeconds => throw _privateConstructorUsedError;
  String get imagePath => throw _privateConstructorUsedError;
  String get audioPath => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  List<String> get recipeChips => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AmbienceCopyWith<Ambience> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AmbienceCopyWith<$Res> {
  factory $AmbienceCopyWith(Ambience value, $Res Function(Ambience) then) =
      _$AmbienceCopyWithImpl<$Res, Ambience>;
  @useResult
  $Res call(
      {String id,
      String title,
      String tag,
      int durationSeconds,
      String imagePath,
      String audioPath,
      String description,
      List<String> recipeChips});
}

/// @nodoc
class _$AmbienceCopyWithImpl<$Res, $Val extends Ambience>
    implements $AmbienceCopyWith<$Res> {
  _$AmbienceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? tag = null,
    Object? durationSeconds = null,
    Object? imagePath = null,
    Object? audioPath = null,
    Object? description = null,
    Object? recipeChips = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      tag: null == tag
          ? _value.tag
          : tag // ignore: cast_nullable_to_non_nullable
              as String,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      audioPath: null == audioPath
          ? _value.audioPath
          : audioPath // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      recipeChips: null == recipeChips
          ? _value.recipeChips
          : recipeChips // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AmbienceImplCopyWith<$Res>
    implements $AmbienceCopyWith<$Res> {
  factory _$$AmbienceImplCopyWith(
          _$AmbienceImpl value, $Res Function(_$AmbienceImpl) then) =
      __$$AmbienceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String tag,
      int durationSeconds,
      String imagePath,
      String audioPath,
      String description,
      List<String> recipeChips});
}

/// @nodoc
class __$$AmbienceImplCopyWithImpl<$Res>
    extends _$AmbienceCopyWithImpl<$Res, _$AmbienceImpl>
    implements _$$AmbienceImplCopyWith<$Res> {
  __$$AmbienceImplCopyWithImpl(
      _$AmbienceImpl _value, $Res Function(_$AmbienceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? tag = null,
    Object? durationSeconds = null,
    Object? imagePath = null,
    Object? audioPath = null,
    Object? description = null,
    Object? recipeChips = null,
  }) {
    return _then(_$AmbienceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      tag: null == tag
          ? _value.tag
          : tag // ignore: cast_nullable_to_non_nullable
              as String,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      audioPath: null == audioPath
          ? _value.audioPath
          : audioPath // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      recipeChips: null == recipeChips
          ? _value._recipeChips
          : recipeChips // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AmbienceImpl implements _Ambience {
  const _$AmbienceImpl(
      {required this.id,
      required this.title,
      required this.tag,
      required this.durationSeconds,
      required this.imagePath,
      required this.audioPath,
      required this.description,
      required final List<String> recipeChips})
      : _recipeChips = recipeChips;

  factory _$AmbienceImpl.fromJson(Map<String, dynamic> json) =>
      _$$AmbienceImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String tag;
  @override
  final int durationSeconds;
  @override
  final String imagePath;
  @override
  final String audioPath;
  @override
  final String description;
  final List<String> _recipeChips;
  @override
  List<String> get recipeChips {
    if (_recipeChips is EqualUnmodifiableListView) return _recipeChips;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recipeChips);
  }

  @override
  String toString() {
    return 'Ambience(id: $id, title: $title, tag: $tag, durationSeconds: $durationSeconds, imagePath: $imagePath, audioPath: $audioPath, description: $description, recipeChips: $recipeChips)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AmbienceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.tag, tag) || other.tag == tag) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other._recipeChips, _recipeChips));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      tag,
      durationSeconds,
      imagePath,
      audioPath,
      description,
      const DeepCollectionEquality().hash(_recipeChips));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AmbienceImplCopyWith<_$AmbienceImpl> get copyWith =>
      __$$AmbienceImplCopyWithImpl<_$AmbienceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AmbienceImplToJson(
      this,
    );
  }
}

abstract class _Ambience implements Ambience {
  const factory _Ambience(
      {required final String id,
      required final String title,
      required final String tag,
      required final int durationSeconds,
      required final String imagePath,
      required final String audioPath,
      required final String description,
      required final List<String> recipeChips}) = _$AmbienceImpl;

  factory _Ambience.fromJson(Map<String, dynamic> json) =
      _$AmbienceImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get tag;
  @override
  int get durationSeconds;
  @override
  String get imagePath;
  @override
  String get audioPath;
  @override
  String get description;
  @override
  List<String> get recipeChips;
  @override
  @JsonKey(ignore: true)
  _$$AmbienceImplCopyWith<_$AmbienceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

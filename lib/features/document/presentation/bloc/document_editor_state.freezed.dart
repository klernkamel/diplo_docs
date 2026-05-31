// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_editor_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DocumentEditorState {
  ApiResult<DocumentEntity> get documentResult =>
      throw _privateConstructorUsedError;
  bool get isSaving => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DocumentEditorStateCopyWith<DocumentEditorState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentEditorStateCopyWith<$Res> {
  factory $DocumentEditorStateCopyWith(
          DocumentEditorState value, $Res Function(DocumentEditorState) then) =
      _$DocumentEditorStateCopyWithImpl<$Res, DocumentEditorState>;
  @useResult
  $Res call({ApiResult<DocumentEntity> documentResult, bool isSaving});

  $ApiResultCopyWith<DocumentEntity, $Res> get documentResult;
}

/// @nodoc
class _$DocumentEditorStateCopyWithImpl<$Res, $Val extends DocumentEditorState>
    implements $DocumentEditorStateCopyWith<$Res> {
  _$DocumentEditorStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentResult = null,
    Object? isSaving = null,
  }) {
    return _then(_value.copyWith(
      documentResult: null == documentResult
          ? _value.documentResult
          : documentResult // ignore: cast_nullable_to_non_nullable
              as ApiResult<DocumentEntity>,
      isSaving: null == isSaving
          ? _value.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ApiResultCopyWith<DocumentEntity, $Res> get documentResult {
    return $ApiResultCopyWith<DocumentEntity, $Res>(_value.documentResult,
        (value) {
      return _then(_value.copyWith(documentResult: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DocumentEditorStateImplCopyWith<$Res>
    implements $DocumentEditorStateCopyWith<$Res> {
  factory _$$DocumentEditorStateImplCopyWith(_$DocumentEditorStateImpl value,
          $Res Function(_$DocumentEditorStateImpl) then) =
      __$$DocumentEditorStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ApiResult<DocumentEntity> documentResult, bool isSaving});

  @override
  $ApiResultCopyWith<DocumentEntity, $Res> get documentResult;
}

/// @nodoc
class __$$DocumentEditorStateImplCopyWithImpl<$Res>
    extends _$DocumentEditorStateCopyWithImpl<$Res, _$DocumentEditorStateImpl>
    implements _$$DocumentEditorStateImplCopyWith<$Res> {
  __$$DocumentEditorStateImplCopyWithImpl(_$DocumentEditorStateImpl _value,
      $Res Function(_$DocumentEditorStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentResult = null,
    Object? isSaving = null,
  }) {
    return _then(_$DocumentEditorStateImpl(
      documentResult: null == documentResult
          ? _value.documentResult
          : documentResult // ignore: cast_nullable_to_non_nullable
              as ApiResult<DocumentEntity>,
      isSaving: null == isSaving
          ? _value.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$DocumentEditorStateImpl implements _DocumentEditorState {
  const _$DocumentEditorStateImpl(
      {this.documentResult = const ApiResult.init(), this.isSaving = false});

  @override
  @JsonKey()
  final ApiResult<DocumentEntity> documentResult;
  @override
  @JsonKey()
  final bool isSaving;

  @override
  String toString() {
    return 'DocumentEditorState(documentResult: $documentResult, isSaving: $isSaving)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentEditorStateImpl &&
            (identical(other.documentResult, documentResult) ||
                other.documentResult == documentResult) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving));
  }

  @override
  int get hashCode => Object.hash(runtimeType, documentResult, isSaving);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentEditorStateImplCopyWith<_$DocumentEditorStateImpl> get copyWith =>
      __$$DocumentEditorStateImplCopyWithImpl<_$DocumentEditorStateImpl>(
          this, _$identity);
}

abstract class _DocumentEditorState implements DocumentEditorState {
  const factory _DocumentEditorState(
      {final ApiResult<DocumentEntity> documentResult,
      final bool isSaving}) = _$DocumentEditorStateImpl;

  @override
  ApiResult<DocumentEntity> get documentResult;
  @override
  bool get isSaving;
  @override
  @JsonKey(ignore: true)
  _$$DocumentEditorStateImplCopyWith<_$DocumentEditorStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

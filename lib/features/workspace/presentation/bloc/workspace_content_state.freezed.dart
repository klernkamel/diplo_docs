// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_content_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$WorkspaceContentState {
  ApiResult<List<FolderEntity>> get foldersResult =>
      throw _privateConstructorUsedError;
  ApiResult<List<DocumentEntity>> get documentsResult =>
      throw _privateConstructorUsedError;
  ApiResult<void> get actionResult => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $WorkspaceContentStateCopyWith<WorkspaceContentState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkspaceContentStateCopyWith<$Res> {
  factory $WorkspaceContentStateCopyWith(WorkspaceContentState value,
          $Res Function(WorkspaceContentState) then) =
      _$WorkspaceContentStateCopyWithImpl<$Res, WorkspaceContentState>;
  @useResult
  $Res call(
      {ApiResult<List<FolderEntity>> foldersResult,
      ApiResult<List<DocumentEntity>> documentsResult,
      ApiResult<void> actionResult});

  $ApiResultCopyWith<List<FolderEntity>, $Res> get foldersResult;
  $ApiResultCopyWith<List<DocumentEntity>, $Res> get documentsResult;
  $ApiResultCopyWith<void, $Res> get actionResult;
}

/// @nodoc
class _$WorkspaceContentStateCopyWithImpl<$Res,
        $Val extends WorkspaceContentState>
    implements $WorkspaceContentStateCopyWith<$Res> {
  _$WorkspaceContentStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? foldersResult = null,
    Object? documentsResult = null,
    Object? actionResult = null,
  }) {
    return _then(_value.copyWith(
      foldersResult: null == foldersResult
          ? _value.foldersResult
          : foldersResult // ignore: cast_nullable_to_non_nullable
              as ApiResult<List<FolderEntity>>,
      documentsResult: null == documentsResult
          ? _value.documentsResult
          : documentsResult // ignore: cast_nullable_to_non_nullable
              as ApiResult<List<DocumentEntity>>,
      actionResult: null == actionResult
          ? _value.actionResult
          : actionResult // ignore: cast_nullable_to_non_nullable
              as ApiResult<void>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ApiResultCopyWith<List<FolderEntity>, $Res> get foldersResult {
    return $ApiResultCopyWith<List<FolderEntity>, $Res>(_value.foldersResult,
        (value) {
      return _then(_value.copyWith(foldersResult: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ApiResultCopyWith<List<DocumentEntity>, $Res> get documentsResult {
    return $ApiResultCopyWith<List<DocumentEntity>, $Res>(
        _value.documentsResult, (value) {
      return _then(_value.copyWith(documentsResult: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ApiResultCopyWith<void, $Res> get actionResult {
    return $ApiResultCopyWith<void, $Res>(_value.actionResult, (value) {
      return _then(_value.copyWith(actionResult: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WorkspaceContentStateImplCopyWith<$Res>
    implements $WorkspaceContentStateCopyWith<$Res> {
  factory _$$WorkspaceContentStateImplCopyWith(
          _$WorkspaceContentStateImpl value,
          $Res Function(_$WorkspaceContentStateImpl) then) =
      __$$WorkspaceContentStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ApiResult<List<FolderEntity>> foldersResult,
      ApiResult<List<DocumentEntity>> documentsResult,
      ApiResult<void> actionResult});

  @override
  $ApiResultCopyWith<List<FolderEntity>, $Res> get foldersResult;
  @override
  $ApiResultCopyWith<List<DocumentEntity>, $Res> get documentsResult;
  @override
  $ApiResultCopyWith<void, $Res> get actionResult;
}

/// @nodoc
class __$$WorkspaceContentStateImplCopyWithImpl<$Res>
    extends _$WorkspaceContentStateCopyWithImpl<$Res,
        _$WorkspaceContentStateImpl>
    implements _$$WorkspaceContentStateImplCopyWith<$Res> {
  __$$WorkspaceContentStateImplCopyWithImpl(_$WorkspaceContentStateImpl _value,
      $Res Function(_$WorkspaceContentStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? foldersResult = null,
    Object? documentsResult = null,
    Object? actionResult = null,
  }) {
    return _then(_$WorkspaceContentStateImpl(
      foldersResult: null == foldersResult
          ? _value.foldersResult
          : foldersResult // ignore: cast_nullable_to_non_nullable
              as ApiResult<List<FolderEntity>>,
      documentsResult: null == documentsResult
          ? _value.documentsResult
          : documentsResult // ignore: cast_nullable_to_non_nullable
              as ApiResult<List<DocumentEntity>>,
      actionResult: null == actionResult
          ? _value.actionResult
          : actionResult // ignore: cast_nullable_to_non_nullable
              as ApiResult<void>,
    ));
  }
}

/// @nodoc

class _$WorkspaceContentStateImpl implements _WorkspaceContentState {
  const _$WorkspaceContentStateImpl(
      {this.foldersResult = const ApiResult.init(),
      this.documentsResult = const ApiResult.init(),
      this.actionResult = const ApiResult.init()});

  @override
  @JsonKey()
  final ApiResult<List<FolderEntity>> foldersResult;
  @override
  @JsonKey()
  final ApiResult<List<DocumentEntity>> documentsResult;
  @override
  @JsonKey()
  final ApiResult<void> actionResult;

  @override
  String toString() {
    return 'WorkspaceContentState(foldersResult: $foldersResult, documentsResult: $documentsResult, actionResult: $actionResult)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkspaceContentStateImpl &&
            (identical(other.foldersResult, foldersResult) ||
                other.foldersResult == foldersResult) &&
            (identical(other.documentsResult, documentsResult) ||
                other.documentsResult == documentsResult) &&
            (identical(other.actionResult, actionResult) ||
                other.actionResult == actionResult));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, foldersResult, documentsResult, actionResult);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkspaceContentStateImplCopyWith<_$WorkspaceContentStateImpl>
      get copyWith => __$$WorkspaceContentStateImplCopyWithImpl<
          _$WorkspaceContentStateImpl>(this, _$identity);
}

abstract class _WorkspaceContentState implements WorkspaceContentState {
  const factory _WorkspaceContentState(
      {final ApiResult<List<FolderEntity>> foldersResult,
      final ApiResult<List<DocumentEntity>> documentsResult,
      final ApiResult<void> actionResult}) = _$WorkspaceContentStateImpl;

  @override
  ApiResult<List<FolderEntity>> get foldersResult;
  @override
  ApiResult<List<DocumentEntity>> get documentsResult;
  @override
  ApiResult<void> get actionResult;
  @override
  @JsonKey(ignore: true)
  _$$WorkspaceContentStateImplCopyWith<_$WorkspaceContentStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}

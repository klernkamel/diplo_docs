// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_content_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$WorkspaceContentEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? parentFolderId) init,
    required TResult Function(
            String title, String? parentFolderId, void Function() onComplete)
        createFolder,
    required TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)
        createDocument,
    required TResult Function(String folderId) deleteFolder,
    required TResult Function(String folderId, String status)
        updateFolderStatus,
    required TResult Function(String documentId) deleteDocument,
    required TResult Function(String documentId, String status)
        updateDocumentStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? parentFolderId)? init,
    TResult? Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult? Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult? Function(String folderId)? deleteFolder,
    TResult? Function(String folderId, String status)? updateFolderStatus,
    TResult? Function(String documentId)? deleteDocument,
    TResult? Function(String documentId, String status)? updateDocumentStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? parentFolderId)? init,
    TResult Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult Function(String folderId)? deleteFolder,
    TResult Function(String folderId, String status)? updateFolderStatus,
    TResult Function(String documentId)? deleteDocument,
    TResult Function(String documentId, String status)? updateDocumentStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitContentEvent value) init,
    required TResult Function(CreateFolderEvent value) createFolder,
    required TResult Function(CreateDocumentEvent value) createDocument,
    required TResult Function(DeleteFolderEvent value) deleteFolder,
    required TResult Function(UpdateFolderStatusEvent value) updateFolderStatus,
    required TResult Function(DeleteDocumentEvent value) deleteDocument,
    required TResult Function(UpdateDocumentStatusEvent value)
        updateDocumentStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitContentEvent value)? init,
    TResult? Function(CreateFolderEvent value)? createFolder,
    TResult? Function(CreateDocumentEvent value)? createDocument,
    TResult? Function(DeleteFolderEvent value)? deleteFolder,
    TResult? Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult? Function(DeleteDocumentEvent value)? deleteDocument,
    TResult? Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitContentEvent value)? init,
    TResult Function(CreateFolderEvent value)? createFolder,
    TResult Function(CreateDocumentEvent value)? createDocument,
    TResult Function(DeleteFolderEvent value)? deleteFolder,
    TResult Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult Function(DeleteDocumentEvent value)? deleteDocument,
    TResult Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkspaceContentEventCopyWith<$Res> {
  factory $WorkspaceContentEventCopyWith(WorkspaceContentEvent value,
          $Res Function(WorkspaceContentEvent) then) =
      _$WorkspaceContentEventCopyWithImpl<$Res, WorkspaceContentEvent>;
}

/// @nodoc
class _$WorkspaceContentEventCopyWithImpl<$Res,
        $Val extends WorkspaceContentEvent>
    implements $WorkspaceContentEventCopyWith<$Res> {
  _$WorkspaceContentEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitContentEventImplCopyWith<$Res> {
  factory _$$InitContentEventImplCopyWith(_$InitContentEventImpl value,
          $Res Function(_$InitContentEventImpl) then) =
      __$$InitContentEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? parentFolderId});
}

/// @nodoc
class __$$InitContentEventImplCopyWithImpl<$Res>
    extends _$WorkspaceContentEventCopyWithImpl<$Res, _$InitContentEventImpl>
    implements _$$InitContentEventImplCopyWith<$Res> {
  __$$InitContentEventImplCopyWithImpl(_$InitContentEventImpl _value,
      $Res Function(_$InitContentEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentFolderId = freezed,
  }) {
    return _then(_$InitContentEventImpl(
      parentFolderId: freezed == parentFolderId
          ? _value.parentFolderId
          : parentFolderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$InitContentEventImpl implements InitContentEvent {
  const _$InitContentEventImpl({this.parentFolderId});

  @override
  final String? parentFolderId;

  @override
  String toString() {
    return 'WorkspaceContentEvent.init(parentFolderId: $parentFolderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitContentEventImpl &&
            (identical(other.parentFolderId, parentFolderId) ||
                other.parentFolderId == parentFolderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, parentFolderId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InitContentEventImplCopyWith<_$InitContentEventImpl> get copyWith =>
      __$$InitContentEventImplCopyWithImpl<_$InitContentEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? parentFolderId) init,
    required TResult Function(
            String title, String? parentFolderId, void Function() onComplete)
        createFolder,
    required TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)
        createDocument,
    required TResult Function(String folderId) deleteFolder,
    required TResult Function(String folderId, String status)
        updateFolderStatus,
    required TResult Function(String documentId) deleteDocument,
    required TResult Function(String documentId, String status)
        updateDocumentStatus,
  }) {
    return init(parentFolderId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? parentFolderId)? init,
    TResult? Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult? Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult? Function(String folderId)? deleteFolder,
    TResult? Function(String folderId, String status)? updateFolderStatus,
    TResult? Function(String documentId)? deleteDocument,
    TResult? Function(String documentId, String status)? updateDocumentStatus,
  }) {
    return init?.call(parentFolderId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? parentFolderId)? init,
    TResult Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult Function(String folderId)? deleteFolder,
    TResult Function(String folderId, String status)? updateFolderStatus,
    TResult Function(String documentId)? deleteDocument,
    TResult Function(String documentId, String status)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(parentFolderId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitContentEvent value) init,
    required TResult Function(CreateFolderEvent value) createFolder,
    required TResult Function(CreateDocumentEvent value) createDocument,
    required TResult Function(DeleteFolderEvent value) deleteFolder,
    required TResult Function(UpdateFolderStatusEvent value) updateFolderStatus,
    required TResult Function(DeleteDocumentEvent value) deleteDocument,
    required TResult Function(UpdateDocumentStatusEvent value)
        updateDocumentStatus,
  }) {
    return init(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitContentEvent value)? init,
    TResult? Function(CreateFolderEvent value)? createFolder,
    TResult? Function(CreateDocumentEvent value)? createDocument,
    TResult? Function(DeleteFolderEvent value)? deleteFolder,
    TResult? Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult? Function(DeleteDocumentEvent value)? deleteDocument,
    TResult? Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
  }) {
    return init?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitContentEvent value)? init,
    TResult Function(CreateFolderEvent value)? createFolder,
    TResult Function(CreateDocumentEvent value)? createDocument,
    TResult Function(DeleteFolderEvent value)? deleteFolder,
    TResult Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult Function(DeleteDocumentEvent value)? deleteDocument,
    TResult Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (init != null) {
      return init(this);
    }
    return orElse();
  }
}

abstract class InitContentEvent implements WorkspaceContentEvent {
  const factory InitContentEvent({final String? parentFolderId}) =
      _$InitContentEventImpl;

  String? get parentFolderId;
  @JsonKey(ignore: true)
  _$$InitContentEventImplCopyWith<_$InitContentEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreateFolderEventImplCopyWith<$Res> {
  factory _$$CreateFolderEventImplCopyWith(_$CreateFolderEventImpl value,
          $Res Function(_$CreateFolderEventImpl) then) =
      __$$CreateFolderEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String title, String? parentFolderId, void Function() onComplete});
}

/// @nodoc
class __$$CreateFolderEventImplCopyWithImpl<$Res>
    extends _$WorkspaceContentEventCopyWithImpl<$Res, _$CreateFolderEventImpl>
    implements _$$CreateFolderEventImplCopyWith<$Res> {
  __$$CreateFolderEventImplCopyWithImpl(_$CreateFolderEventImpl _value,
      $Res Function(_$CreateFolderEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? parentFolderId = freezed,
    Object? onComplete = null,
  }) {
    return _then(_$CreateFolderEventImpl(
      null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      parentFolderId: freezed == parentFolderId
          ? _value.parentFolderId
          : parentFolderId // ignore: cast_nullable_to_non_nullable
              as String?,
      onComplete: null == onComplete
          ? _value.onComplete
          : onComplete // ignore: cast_nullable_to_non_nullable
              as void Function(),
    ));
  }
}

/// @nodoc

class _$CreateFolderEventImpl implements CreateFolderEvent {
  const _$CreateFolderEventImpl(this.title,
      {this.parentFolderId, required this.onComplete});

  @override
  final String title;
  @override
  final String? parentFolderId;
  @override
  final void Function() onComplete;

  @override
  String toString() {
    return 'WorkspaceContentEvent.createFolder(title: $title, parentFolderId: $parentFolderId, onComplete: $onComplete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateFolderEventImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.parentFolderId, parentFolderId) ||
                other.parentFolderId == parentFolderId) &&
            (identical(other.onComplete, onComplete) ||
                other.onComplete == onComplete));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, title, parentFolderId, onComplete);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateFolderEventImplCopyWith<_$CreateFolderEventImpl> get copyWith =>
      __$$CreateFolderEventImplCopyWithImpl<_$CreateFolderEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? parentFolderId) init,
    required TResult Function(
            String title, String? parentFolderId, void Function() onComplete)
        createFolder,
    required TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)
        createDocument,
    required TResult Function(String folderId) deleteFolder,
    required TResult Function(String folderId, String status)
        updateFolderStatus,
    required TResult Function(String documentId) deleteDocument,
    required TResult Function(String documentId, String status)
        updateDocumentStatus,
  }) {
    return createFolder(title, parentFolderId, onComplete);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? parentFolderId)? init,
    TResult? Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult? Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult? Function(String folderId)? deleteFolder,
    TResult? Function(String folderId, String status)? updateFolderStatus,
    TResult? Function(String documentId)? deleteDocument,
    TResult? Function(String documentId, String status)? updateDocumentStatus,
  }) {
    return createFolder?.call(title, parentFolderId, onComplete);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? parentFolderId)? init,
    TResult Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult Function(String folderId)? deleteFolder,
    TResult Function(String folderId, String status)? updateFolderStatus,
    TResult Function(String documentId)? deleteDocument,
    TResult Function(String documentId, String status)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (createFolder != null) {
      return createFolder(title, parentFolderId, onComplete);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitContentEvent value) init,
    required TResult Function(CreateFolderEvent value) createFolder,
    required TResult Function(CreateDocumentEvent value) createDocument,
    required TResult Function(DeleteFolderEvent value) deleteFolder,
    required TResult Function(UpdateFolderStatusEvent value) updateFolderStatus,
    required TResult Function(DeleteDocumentEvent value) deleteDocument,
    required TResult Function(UpdateDocumentStatusEvent value)
        updateDocumentStatus,
  }) {
    return createFolder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitContentEvent value)? init,
    TResult? Function(CreateFolderEvent value)? createFolder,
    TResult? Function(CreateDocumentEvent value)? createDocument,
    TResult? Function(DeleteFolderEvent value)? deleteFolder,
    TResult? Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult? Function(DeleteDocumentEvent value)? deleteDocument,
    TResult? Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
  }) {
    return createFolder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitContentEvent value)? init,
    TResult Function(CreateFolderEvent value)? createFolder,
    TResult Function(CreateDocumentEvent value)? createDocument,
    TResult Function(DeleteFolderEvent value)? deleteFolder,
    TResult Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult Function(DeleteDocumentEvent value)? deleteDocument,
    TResult Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (createFolder != null) {
      return createFolder(this);
    }
    return orElse();
  }
}

abstract class CreateFolderEvent implements WorkspaceContentEvent {
  const factory CreateFolderEvent(final String title,
      {final String? parentFolderId,
      required final void Function() onComplete}) = _$CreateFolderEventImpl;

  String get title;
  String? get parentFolderId;
  void Function() get onComplete;
  @JsonKey(ignore: true)
  _$$CreateFolderEventImplCopyWith<_$CreateFolderEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreateDocumentEventImplCopyWith<$Res> {
  factory _$$CreateDocumentEventImplCopyWith(_$CreateDocumentEventImpl value,
          $Res Function(_$CreateDocumentEventImpl) then) =
      __$$CreateDocumentEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String title,
      String? folderId,
      String? content,
      void Function() onComplete});
}

/// @nodoc
class __$$CreateDocumentEventImplCopyWithImpl<$Res>
    extends _$WorkspaceContentEventCopyWithImpl<$Res, _$CreateDocumentEventImpl>
    implements _$$CreateDocumentEventImplCopyWith<$Res> {
  __$$CreateDocumentEventImplCopyWithImpl(_$CreateDocumentEventImpl _value,
      $Res Function(_$CreateDocumentEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? folderId = freezed,
    Object? content = freezed,
    Object? onComplete = null,
  }) {
    return _then(_$CreateDocumentEventImpl(
      null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      folderId: freezed == folderId
          ? _value.folderId
          : folderId // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      onComplete: null == onComplete
          ? _value.onComplete
          : onComplete // ignore: cast_nullable_to_non_nullable
              as void Function(),
    ));
  }
}

/// @nodoc

class _$CreateDocumentEventImpl implements CreateDocumentEvent {
  const _$CreateDocumentEventImpl(this.title,
      {this.folderId, this.content, required this.onComplete});

  @override
  final String title;
  @override
  final String? folderId;
  @override
  final String? content;
  @override
  final void Function() onComplete;

  @override
  String toString() {
    return 'WorkspaceContentEvent.createDocument(title: $title, folderId: $folderId, content: $content, onComplete: $onComplete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateDocumentEventImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.folderId, folderId) ||
                other.folderId == folderId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.onComplete, onComplete) ||
                other.onComplete == onComplete));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, title, folderId, content, onComplete);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateDocumentEventImplCopyWith<_$CreateDocumentEventImpl> get copyWith =>
      __$$CreateDocumentEventImplCopyWithImpl<_$CreateDocumentEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? parentFolderId) init,
    required TResult Function(
            String title, String? parentFolderId, void Function() onComplete)
        createFolder,
    required TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)
        createDocument,
    required TResult Function(String folderId) deleteFolder,
    required TResult Function(String folderId, String status)
        updateFolderStatus,
    required TResult Function(String documentId) deleteDocument,
    required TResult Function(String documentId, String status)
        updateDocumentStatus,
  }) {
    return createDocument(title, folderId, content, onComplete);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? parentFolderId)? init,
    TResult? Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult? Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult? Function(String folderId)? deleteFolder,
    TResult? Function(String folderId, String status)? updateFolderStatus,
    TResult? Function(String documentId)? deleteDocument,
    TResult? Function(String documentId, String status)? updateDocumentStatus,
  }) {
    return createDocument?.call(title, folderId, content, onComplete);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? parentFolderId)? init,
    TResult Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult Function(String folderId)? deleteFolder,
    TResult Function(String folderId, String status)? updateFolderStatus,
    TResult Function(String documentId)? deleteDocument,
    TResult Function(String documentId, String status)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (createDocument != null) {
      return createDocument(title, folderId, content, onComplete);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitContentEvent value) init,
    required TResult Function(CreateFolderEvent value) createFolder,
    required TResult Function(CreateDocumentEvent value) createDocument,
    required TResult Function(DeleteFolderEvent value) deleteFolder,
    required TResult Function(UpdateFolderStatusEvent value) updateFolderStatus,
    required TResult Function(DeleteDocumentEvent value) deleteDocument,
    required TResult Function(UpdateDocumentStatusEvent value)
        updateDocumentStatus,
  }) {
    return createDocument(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitContentEvent value)? init,
    TResult? Function(CreateFolderEvent value)? createFolder,
    TResult? Function(CreateDocumentEvent value)? createDocument,
    TResult? Function(DeleteFolderEvent value)? deleteFolder,
    TResult? Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult? Function(DeleteDocumentEvent value)? deleteDocument,
    TResult? Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
  }) {
    return createDocument?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitContentEvent value)? init,
    TResult Function(CreateFolderEvent value)? createFolder,
    TResult Function(CreateDocumentEvent value)? createDocument,
    TResult Function(DeleteFolderEvent value)? deleteFolder,
    TResult Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult Function(DeleteDocumentEvent value)? deleteDocument,
    TResult Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (createDocument != null) {
      return createDocument(this);
    }
    return orElse();
  }
}

abstract class CreateDocumentEvent implements WorkspaceContentEvent {
  const factory CreateDocumentEvent(final String title,
      {final String? folderId,
      final String? content,
      required final void Function() onComplete}) = _$CreateDocumentEventImpl;

  String get title;
  String? get folderId;
  String? get content;
  void Function() get onComplete;
  @JsonKey(ignore: true)
  _$$CreateDocumentEventImplCopyWith<_$CreateDocumentEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteFolderEventImplCopyWith<$Res> {
  factory _$$DeleteFolderEventImplCopyWith(_$DeleteFolderEventImpl value,
          $Res Function(_$DeleteFolderEventImpl) then) =
      __$$DeleteFolderEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String folderId});
}

/// @nodoc
class __$$DeleteFolderEventImplCopyWithImpl<$Res>
    extends _$WorkspaceContentEventCopyWithImpl<$Res, _$DeleteFolderEventImpl>
    implements _$$DeleteFolderEventImplCopyWith<$Res> {
  __$$DeleteFolderEventImplCopyWithImpl(_$DeleteFolderEventImpl _value,
      $Res Function(_$DeleteFolderEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? folderId = null,
  }) {
    return _then(_$DeleteFolderEventImpl(
      null == folderId
          ? _value.folderId
          : folderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$DeleteFolderEventImpl implements DeleteFolderEvent {
  const _$DeleteFolderEventImpl(this.folderId);

  @override
  final String folderId;

  @override
  String toString() {
    return 'WorkspaceContentEvent.deleteFolder(folderId: $folderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteFolderEventImpl &&
            (identical(other.folderId, folderId) ||
                other.folderId == folderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, folderId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteFolderEventImplCopyWith<_$DeleteFolderEventImpl> get copyWith =>
      __$$DeleteFolderEventImplCopyWithImpl<_$DeleteFolderEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? parentFolderId) init,
    required TResult Function(
            String title, String? parentFolderId, void Function() onComplete)
        createFolder,
    required TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)
        createDocument,
    required TResult Function(String folderId) deleteFolder,
    required TResult Function(String folderId, String status)
        updateFolderStatus,
    required TResult Function(String documentId) deleteDocument,
    required TResult Function(String documentId, String status)
        updateDocumentStatus,
  }) {
    return deleteFolder(folderId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? parentFolderId)? init,
    TResult? Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult? Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult? Function(String folderId)? deleteFolder,
    TResult? Function(String folderId, String status)? updateFolderStatus,
    TResult? Function(String documentId)? deleteDocument,
    TResult? Function(String documentId, String status)? updateDocumentStatus,
  }) {
    return deleteFolder?.call(folderId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? parentFolderId)? init,
    TResult Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult Function(String folderId)? deleteFolder,
    TResult Function(String folderId, String status)? updateFolderStatus,
    TResult Function(String documentId)? deleteDocument,
    TResult Function(String documentId, String status)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (deleteFolder != null) {
      return deleteFolder(folderId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitContentEvent value) init,
    required TResult Function(CreateFolderEvent value) createFolder,
    required TResult Function(CreateDocumentEvent value) createDocument,
    required TResult Function(DeleteFolderEvent value) deleteFolder,
    required TResult Function(UpdateFolderStatusEvent value) updateFolderStatus,
    required TResult Function(DeleteDocumentEvent value) deleteDocument,
    required TResult Function(UpdateDocumentStatusEvent value)
        updateDocumentStatus,
  }) {
    return deleteFolder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitContentEvent value)? init,
    TResult? Function(CreateFolderEvent value)? createFolder,
    TResult? Function(CreateDocumentEvent value)? createDocument,
    TResult? Function(DeleteFolderEvent value)? deleteFolder,
    TResult? Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult? Function(DeleteDocumentEvent value)? deleteDocument,
    TResult? Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
  }) {
    return deleteFolder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitContentEvent value)? init,
    TResult Function(CreateFolderEvent value)? createFolder,
    TResult Function(CreateDocumentEvent value)? createDocument,
    TResult Function(DeleteFolderEvent value)? deleteFolder,
    TResult Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult Function(DeleteDocumentEvent value)? deleteDocument,
    TResult Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (deleteFolder != null) {
      return deleteFolder(this);
    }
    return orElse();
  }
}

abstract class DeleteFolderEvent implements WorkspaceContentEvent {
  const factory DeleteFolderEvent(final String folderId) =
      _$DeleteFolderEventImpl;

  String get folderId;
  @JsonKey(ignore: true)
  _$$DeleteFolderEventImplCopyWith<_$DeleteFolderEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateFolderStatusEventImplCopyWith<$Res> {
  factory _$$UpdateFolderStatusEventImplCopyWith(
          _$UpdateFolderStatusEventImpl value,
          $Res Function(_$UpdateFolderStatusEventImpl) then) =
      __$$UpdateFolderStatusEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String folderId, String status});
}

/// @nodoc
class __$$UpdateFolderStatusEventImplCopyWithImpl<$Res>
    extends _$WorkspaceContentEventCopyWithImpl<$Res,
        _$UpdateFolderStatusEventImpl>
    implements _$$UpdateFolderStatusEventImplCopyWith<$Res> {
  __$$UpdateFolderStatusEventImplCopyWithImpl(
      _$UpdateFolderStatusEventImpl _value,
      $Res Function(_$UpdateFolderStatusEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? folderId = null,
    Object? status = null,
  }) {
    return _then(_$UpdateFolderStatusEventImpl(
      null == folderId
          ? _value.folderId
          : folderId // ignore: cast_nullable_to_non_nullable
              as String,
      null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UpdateFolderStatusEventImpl implements UpdateFolderStatusEvent {
  const _$UpdateFolderStatusEventImpl(this.folderId, this.status);

  @override
  final String folderId;
  @override
  final String status;

  @override
  String toString() {
    return 'WorkspaceContentEvent.updateFolderStatus(folderId: $folderId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateFolderStatusEventImpl &&
            (identical(other.folderId, folderId) ||
                other.folderId == folderId) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, folderId, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateFolderStatusEventImplCopyWith<_$UpdateFolderStatusEventImpl>
      get copyWith => __$$UpdateFolderStatusEventImplCopyWithImpl<
          _$UpdateFolderStatusEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? parentFolderId) init,
    required TResult Function(
            String title, String? parentFolderId, void Function() onComplete)
        createFolder,
    required TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)
        createDocument,
    required TResult Function(String folderId) deleteFolder,
    required TResult Function(String folderId, String status)
        updateFolderStatus,
    required TResult Function(String documentId) deleteDocument,
    required TResult Function(String documentId, String status)
        updateDocumentStatus,
  }) {
    return updateFolderStatus(folderId, status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? parentFolderId)? init,
    TResult? Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult? Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult? Function(String folderId)? deleteFolder,
    TResult? Function(String folderId, String status)? updateFolderStatus,
    TResult? Function(String documentId)? deleteDocument,
    TResult? Function(String documentId, String status)? updateDocumentStatus,
  }) {
    return updateFolderStatus?.call(folderId, status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? parentFolderId)? init,
    TResult Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult Function(String folderId)? deleteFolder,
    TResult Function(String folderId, String status)? updateFolderStatus,
    TResult Function(String documentId)? deleteDocument,
    TResult Function(String documentId, String status)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (updateFolderStatus != null) {
      return updateFolderStatus(folderId, status);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitContentEvent value) init,
    required TResult Function(CreateFolderEvent value) createFolder,
    required TResult Function(CreateDocumentEvent value) createDocument,
    required TResult Function(DeleteFolderEvent value) deleteFolder,
    required TResult Function(UpdateFolderStatusEvent value) updateFolderStatus,
    required TResult Function(DeleteDocumentEvent value) deleteDocument,
    required TResult Function(UpdateDocumentStatusEvent value)
        updateDocumentStatus,
  }) {
    return updateFolderStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitContentEvent value)? init,
    TResult? Function(CreateFolderEvent value)? createFolder,
    TResult? Function(CreateDocumentEvent value)? createDocument,
    TResult? Function(DeleteFolderEvent value)? deleteFolder,
    TResult? Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult? Function(DeleteDocumentEvent value)? deleteDocument,
    TResult? Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
  }) {
    return updateFolderStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitContentEvent value)? init,
    TResult Function(CreateFolderEvent value)? createFolder,
    TResult Function(CreateDocumentEvent value)? createDocument,
    TResult Function(DeleteFolderEvent value)? deleteFolder,
    TResult Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult Function(DeleteDocumentEvent value)? deleteDocument,
    TResult Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (updateFolderStatus != null) {
      return updateFolderStatus(this);
    }
    return orElse();
  }
}

abstract class UpdateFolderStatusEvent implements WorkspaceContentEvent {
  const factory UpdateFolderStatusEvent(
          final String folderId, final String status) =
      _$UpdateFolderStatusEventImpl;

  String get folderId;
  String get status;
  @JsonKey(ignore: true)
  _$$UpdateFolderStatusEventImplCopyWith<_$UpdateFolderStatusEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteDocumentEventImplCopyWith<$Res> {
  factory _$$DeleteDocumentEventImplCopyWith(_$DeleteDocumentEventImpl value,
          $Res Function(_$DeleteDocumentEventImpl) then) =
      __$$DeleteDocumentEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String documentId});
}

/// @nodoc
class __$$DeleteDocumentEventImplCopyWithImpl<$Res>
    extends _$WorkspaceContentEventCopyWithImpl<$Res, _$DeleteDocumentEventImpl>
    implements _$$DeleteDocumentEventImplCopyWith<$Res> {
  __$$DeleteDocumentEventImplCopyWithImpl(_$DeleteDocumentEventImpl _value,
      $Res Function(_$DeleteDocumentEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentId = null,
  }) {
    return _then(_$DeleteDocumentEventImpl(
      null == documentId
          ? _value.documentId
          : documentId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$DeleteDocumentEventImpl implements DeleteDocumentEvent {
  const _$DeleteDocumentEventImpl(this.documentId);

  @override
  final String documentId;

  @override
  String toString() {
    return 'WorkspaceContentEvent.deleteDocument(documentId: $documentId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteDocumentEventImpl &&
            (identical(other.documentId, documentId) ||
                other.documentId == documentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, documentId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteDocumentEventImplCopyWith<_$DeleteDocumentEventImpl> get copyWith =>
      __$$DeleteDocumentEventImplCopyWithImpl<_$DeleteDocumentEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? parentFolderId) init,
    required TResult Function(
            String title, String? parentFolderId, void Function() onComplete)
        createFolder,
    required TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)
        createDocument,
    required TResult Function(String folderId) deleteFolder,
    required TResult Function(String folderId, String status)
        updateFolderStatus,
    required TResult Function(String documentId) deleteDocument,
    required TResult Function(String documentId, String status)
        updateDocumentStatus,
  }) {
    return deleteDocument(documentId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? parentFolderId)? init,
    TResult? Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult? Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult? Function(String folderId)? deleteFolder,
    TResult? Function(String folderId, String status)? updateFolderStatus,
    TResult? Function(String documentId)? deleteDocument,
    TResult? Function(String documentId, String status)? updateDocumentStatus,
  }) {
    return deleteDocument?.call(documentId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? parentFolderId)? init,
    TResult Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult Function(String folderId)? deleteFolder,
    TResult Function(String folderId, String status)? updateFolderStatus,
    TResult Function(String documentId)? deleteDocument,
    TResult Function(String documentId, String status)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (deleteDocument != null) {
      return deleteDocument(documentId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitContentEvent value) init,
    required TResult Function(CreateFolderEvent value) createFolder,
    required TResult Function(CreateDocumentEvent value) createDocument,
    required TResult Function(DeleteFolderEvent value) deleteFolder,
    required TResult Function(UpdateFolderStatusEvent value) updateFolderStatus,
    required TResult Function(DeleteDocumentEvent value) deleteDocument,
    required TResult Function(UpdateDocumentStatusEvent value)
        updateDocumentStatus,
  }) {
    return deleteDocument(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitContentEvent value)? init,
    TResult? Function(CreateFolderEvent value)? createFolder,
    TResult? Function(CreateDocumentEvent value)? createDocument,
    TResult? Function(DeleteFolderEvent value)? deleteFolder,
    TResult? Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult? Function(DeleteDocumentEvent value)? deleteDocument,
    TResult? Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
  }) {
    return deleteDocument?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitContentEvent value)? init,
    TResult Function(CreateFolderEvent value)? createFolder,
    TResult Function(CreateDocumentEvent value)? createDocument,
    TResult Function(DeleteFolderEvent value)? deleteFolder,
    TResult Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult Function(DeleteDocumentEvent value)? deleteDocument,
    TResult Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (deleteDocument != null) {
      return deleteDocument(this);
    }
    return orElse();
  }
}

abstract class DeleteDocumentEvent implements WorkspaceContentEvent {
  const factory DeleteDocumentEvent(final String documentId) =
      _$DeleteDocumentEventImpl;

  String get documentId;
  @JsonKey(ignore: true)
  _$$DeleteDocumentEventImplCopyWith<_$DeleteDocumentEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateDocumentStatusEventImplCopyWith<$Res> {
  factory _$$UpdateDocumentStatusEventImplCopyWith(
          _$UpdateDocumentStatusEventImpl value,
          $Res Function(_$UpdateDocumentStatusEventImpl) then) =
      __$$UpdateDocumentStatusEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String documentId, String status});
}

/// @nodoc
class __$$UpdateDocumentStatusEventImplCopyWithImpl<$Res>
    extends _$WorkspaceContentEventCopyWithImpl<$Res,
        _$UpdateDocumentStatusEventImpl>
    implements _$$UpdateDocumentStatusEventImplCopyWith<$Res> {
  __$$UpdateDocumentStatusEventImplCopyWithImpl(
      _$UpdateDocumentStatusEventImpl _value,
      $Res Function(_$UpdateDocumentStatusEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentId = null,
    Object? status = null,
  }) {
    return _then(_$UpdateDocumentStatusEventImpl(
      null == documentId
          ? _value.documentId
          : documentId // ignore: cast_nullable_to_non_nullable
              as String,
      null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UpdateDocumentStatusEventImpl implements UpdateDocumentStatusEvent {
  const _$UpdateDocumentStatusEventImpl(this.documentId, this.status);

  @override
  final String documentId;
  @override
  final String status;

  @override
  String toString() {
    return 'WorkspaceContentEvent.updateDocumentStatus(documentId: $documentId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateDocumentStatusEventImpl &&
            (identical(other.documentId, documentId) ||
                other.documentId == documentId) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, documentId, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateDocumentStatusEventImplCopyWith<_$UpdateDocumentStatusEventImpl>
      get copyWith => __$$UpdateDocumentStatusEventImplCopyWithImpl<
          _$UpdateDocumentStatusEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? parentFolderId) init,
    required TResult Function(
            String title, String? parentFolderId, void Function() onComplete)
        createFolder,
    required TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)
        createDocument,
    required TResult Function(String folderId) deleteFolder,
    required TResult Function(String folderId, String status)
        updateFolderStatus,
    required TResult Function(String documentId) deleteDocument,
    required TResult Function(String documentId, String status)
        updateDocumentStatus,
  }) {
    return updateDocumentStatus(documentId, status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? parentFolderId)? init,
    TResult? Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult? Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult? Function(String folderId)? deleteFolder,
    TResult? Function(String folderId, String status)? updateFolderStatus,
    TResult? Function(String documentId)? deleteDocument,
    TResult? Function(String documentId, String status)? updateDocumentStatus,
  }) {
    return updateDocumentStatus?.call(documentId, status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? parentFolderId)? init,
    TResult Function(
            String title, String? parentFolderId, void Function() onComplete)?
        createFolder,
    TResult Function(String title, String? folderId, String? content,
            void Function() onComplete)?
        createDocument,
    TResult Function(String folderId)? deleteFolder,
    TResult Function(String folderId, String status)? updateFolderStatus,
    TResult Function(String documentId)? deleteDocument,
    TResult Function(String documentId, String status)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (updateDocumentStatus != null) {
      return updateDocumentStatus(documentId, status);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InitContentEvent value) init,
    required TResult Function(CreateFolderEvent value) createFolder,
    required TResult Function(CreateDocumentEvent value) createDocument,
    required TResult Function(DeleteFolderEvent value) deleteFolder,
    required TResult Function(UpdateFolderStatusEvent value) updateFolderStatus,
    required TResult Function(DeleteDocumentEvent value) deleteDocument,
    required TResult Function(UpdateDocumentStatusEvent value)
        updateDocumentStatus,
  }) {
    return updateDocumentStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InitContentEvent value)? init,
    TResult? Function(CreateFolderEvent value)? createFolder,
    TResult? Function(CreateDocumentEvent value)? createDocument,
    TResult? Function(DeleteFolderEvent value)? deleteFolder,
    TResult? Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult? Function(DeleteDocumentEvent value)? deleteDocument,
    TResult? Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
  }) {
    return updateDocumentStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InitContentEvent value)? init,
    TResult Function(CreateFolderEvent value)? createFolder,
    TResult Function(CreateDocumentEvent value)? createDocument,
    TResult Function(DeleteFolderEvent value)? deleteFolder,
    TResult Function(UpdateFolderStatusEvent value)? updateFolderStatus,
    TResult Function(DeleteDocumentEvent value)? deleteDocument,
    TResult Function(UpdateDocumentStatusEvent value)? updateDocumentStatus,
    required TResult orElse(),
  }) {
    if (updateDocumentStatus != null) {
      return updateDocumentStatus(this);
    }
    return orElse();
  }
}

abstract class UpdateDocumentStatusEvent implements WorkspaceContentEvent {
  const factory UpdateDocumentStatusEvent(
          final String documentId, final String status) =
      _$UpdateDocumentStatusEventImpl;

  String get documentId;
  String get status;
  @JsonKey(ignore: true)
  _$$UpdateDocumentStatusEventImplCopyWith<_$UpdateDocumentStatusEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

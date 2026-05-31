// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_editor_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DocumentEditorEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadDocument,
    required TResult Function(String deltaJson) contentChanged,
    required TResult Function(String title) titleChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadDocument,
    TResult? Function(String deltaJson)? contentChanged,
    TResult? Function(String title)? titleChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadDocument,
    TResult Function(String deltaJson)? contentChanged,
    TResult Function(String title)? titleChanged,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDocumentEvent value) loadDocument,
    required TResult Function(ContentChangedEvent value) contentChanged,
    required TResult Function(TitleChangedEvent value) titleChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDocumentEvent value)? loadDocument,
    TResult? Function(ContentChangedEvent value)? contentChanged,
    TResult? Function(TitleChangedEvent value)? titleChanged,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDocumentEvent value)? loadDocument,
    TResult Function(ContentChangedEvent value)? contentChanged,
    TResult Function(TitleChangedEvent value)? titleChanged,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentEditorEventCopyWith<$Res> {
  factory $DocumentEditorEventCopyWith(
          DocumentEditorEvent value, $Res Function(DocumentEditorEvent) then) =
      _$DocumentEditorEventCopyWithImpl<$Res, DocumentEditorEvent>;
}

/// @nodoc
class _$DocumentEditorEventCopyWithImpl<$Res, $Val extends DocumentEditorEvent>
    implements $DocumentEditorEventCopyWith<$Res> {
  _$DocumentEditorEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LoadDocumentEventImplCopyWith<$Res> {
  factory _$$LoadDocumentEventImplCopyWith(_$LoadDocumentEventImpl value,
          $Res Function(_$LoadDocumentEventImpl) then) =
      __$$LoadDocumentEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadDocumentEventImplCopyWithImpl<$Res>
    extends _$DocumentEditorEventCopyWithImpl<$Res, _$LoadDocumentEventImpl>
    implements _$$LoadDocumentEventImplCopyWith<$Res> {
  __$$LoadDocumentEventImplCopyWithImpl(_$LoadDocumentEventImpl _value,
      $Res Function(_$LoadDocumentEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadDocumentEventImpl implements LoadDocumentEvent {
  const _$LoadDocumentEventImpl();

  @override
  String toString() {
    return 'DocumentEditorEvent.loadDocument()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadDocumentEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadDocument,
    required TResult Function(String deltaJson) contentChanged,
    required TResult Function(String title) titleChanged,
  }) {
    return loadDocument();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadDocument,
    TResult? Function(String deltaJson)? contentChanged,
    TResult? Function(String title)? titleChanged,
  }) {
    return loadDocument?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadDocument,
    TResult Function(String deltaJson)? contentChanged,
    TResult Function(String title)? titleChanged,
    required TResult orElse(),
  }) {
    if (loadDocument != null) {
      return loadDocument();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDocumentEvent value) loadDocument,
    required TResult Function(ContentChangedEvent value) contentChanged,
    required TResult Function(TitleChangedEvent value) titleChanged,
  }) {
    return loadDocument(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDocumentEvent value)? loadDocument,
    TResult? Function(ContentChangedEvent value)? contentChanged,
    TResult? Function(TitleChangedEvent value)? titleChanged,
  }) {
    return loadDocument?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDocumentEvent value)? loadDocument,
    TResult Function(ContentChangedEvent value)? contentChanged,
    TResult Function(TitleChangedEvent value)? titleChanged,
    required TResult orElse(),
  }) {
    if (loadDocument != null) {
      return loadDocument(this);
    }
    return orElse();
  }
}

abstract class LoadDocumentEvent implements DocumentEditorEvent {
  const factory LoadDocumentEvent() = _$LoadDocumentEventImpl;
}

/// @nodoc
abstract class _$$ContentChangedEventImplCopyWith<$Res> {
  factory _$$ContentChangedEventImplCopyWith(_$ContentChangedEventImpl value,
          $Res Function(_$ContentChangedEventImpl) then) =
      __$$ContentChangedEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String deltaJson});
}

/// @nodoc
class __$$ContentChangedEventImplCopyWithImpl<$Res>
    extends _$DocumentEditorEventCopyWithImpl<$Res, _$ContentChangedEventImpl>
    implements _$$ContentChangedEventImplCopyWith<$Res> {
  __$$ContentChangedEventImplCopyWithImpl(_$ContentChangedEventImpl _value,
      $Res Function(_$ContentChangedEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deltaJson = null,
  }) {
    return _then(_$ContentChangedEventImpl(
      null == deltaJson
          ? _value.deltaJson
          : deltaJson // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ContentChangedEventImpl implements ContentChangedEvent {
  const _$ContentChangedEventImpl(this.deltaJson);

  @override
  final String deltaJson;

  @override
  String toString() {
    return 'DocumentEditorEvent.contentChanged(deltaJson: $deltaJson)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentChangedEventImpl &&
            (identical(other.deltaJson, deltaJson) ||
                other.deltaJson == deltaJson));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deltaJson);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentChangedEventImplCopyWith<_$ContentChangedEventImpl> get copyWith =>
      __$$ContentChangedEventImplCopyWithImpl<_$ContentChangedEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadDocument,
    required TResult Function(String deltaJson) contentChanged,
    required TResult Function(String title) titleChanged,
  }) {
    return contentChanged(deltaJson);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadDocument,
    TResult? Function(String deltaJson)? contentChanged,
    TResult? Function(String title)? titleChanged,
  }) {
    return contentChanged?.call(deltaJson);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadDocument,
    TResult Function(String deltaJson)? contentChanged,
    TResult Function(String title)? titleChanged,
    required TResult orElse(),
  }) {
    if (contentChanged != null) {
      return contentChanged(deltaJson);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDocumentEvent value) loadDocument,
    required TResult Function(ContentChangedEvent value) contentChanged,
    required TResult Function(TitleChangedEvent value) titleChanged,
  }) {
    return contentChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDocumentEvent value)? loadDocument,
    TResult? Function(ContentChangedEvent value)? contentChanged,
    TResult? Function(TitleChangedEvent value)? titleChanged,
  }) {
    return contentChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDocumentEvent value)? loadDocument,
    TResult Function(ContentChangedEvent value)? contentChanged,
    TResult Function(TitleChangedEvent value)? titleChanged,
    required TResult orElse(),
  }) {
    if (contentChanged != null) {
      return contentChanged(this);
    }
    return orElse();
  }
}

abstract class ContentChangedEvent implements DocumentEditorEvent {
  const factory ContentChangedEvent(final String deltaJson) =
      _$ContentChangedEventImpl;

  String get deltaJson;
  @JsonKey(ignore: true)
  _$$ContentChangedEventImplCopyWith<_$ContentChangedEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TitleChangedEventImplCopyWith<$Res> {
  factory _$$TitleChangedEventImplCopyWith(_$TitleChangedEventImpl value,
          $Res Function(_$TitleChangedEventImpl) then) =
      __$$TitleChangedEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String title});
}

/// @nodoc
class __$$TitleChangedEventImplCopyWithImpl<$Res>
    extends _$DocumentEditorEventCopyWithImpl<$Res, _$TitleChangedEventImpl>
    implements _$$TitleChangedEventImplCopyWith<$Res> {
  __$$TitleChangedEventImplCopyWithImpl(_$TitleChangedEventImpl _value,
      $Res Function(_$TitleChangedEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
  }) {
    return _then(_$TitleChangedEventImpl(
      null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$TitleChangedEventImpl implements TitleChangedEvent {
  const _$TitleChangedEventImpl(this.title);

  @override
  final String title;

  @override
  String toString() {
    return 'DocumentEditorEvent.titleChanged(title: $title)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TitleChangedEventImpl &&
            (identical(other.title, title) || other.title == title));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TitleChangedEventImplCopyWith<_$TitleChangedEventImpl> get copyWith =>
      __$$TitleChangedEventImplCopyWithImpl<_$TitleChangedEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadDocument,
    required TResult Function(String deltaJson) contentChanged,
    required TResult Function(String title) titleChanged,
  }) {
    return titleChanged(title);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadDocument,
    TResult? Function(String deltaJson)? contentChanged,
    TResult? Function(String title)? titleChanged,
  }) {
    return titleChanged?.call(title);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadDocument,
    TResult Function(String deltaJson)? contentChanged,
    TResult Function(String title)? titleChanged,
    required TResult orElse(),
  }) {
    if (titleChanged != null) {
      return titleChanged(title);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadDocumentEvent value) loadDocument,
    required TResult Function(ContentChangedEvent value) contentChanged,
    required TResult Function(TitleChangedEvent value) titleChanged,
  }) {
    return titleChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadDocumentEvent value)? loadDocument,
    TResult? Function(ContentChangedEvent value)? contentChanged,
    TResult? Function(TitleChangedEvent value)? titleChanged,
  }) {
    return titleChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadDocumentEvent value)? loadDocument,
    TResult Function(ContentChangedEvent value)? contentChanged,
    TResult Function(TitleChangedEvent value)? titleChanged,
    required TResult orElse(),
  }) {
    if (titleChanged != null) {
      return titleChanged(this);
    }
    return orElse();
  }
}

abstract class TitleChangedEvent implements DocumentEditorEvent {
  const factory TitleChangedEvent(final String title) = _$TitleChangedEventImpl;

  String get title;
  @JsonKey(ignore: true)
  _$$TitleChangedEventImplCopyWith<_$TitleChangedEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

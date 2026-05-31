import 'package:freezed_annotation/freezed_annotation.dart';
part 'document_editor_event.freezed.dart';

@freezed
class DocumentEditorEvent with _$DocumentEditorEvent {
  const factory DocumentEditorEvent.loadDocument() = LoadDocumentEvent;
  const factory DocumentEditorEvent.contentChanged(String deltaJson) = ContentChangedEvent;
  const factory DocumentEditorEvent.titleChanged(String title) = TitleChangedEvent;
}

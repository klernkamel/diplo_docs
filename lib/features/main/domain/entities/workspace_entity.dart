import 'package:equatable/equatable.dart';
import '../../../../core/utils/app_status.dart';

class WorkspaceEntity extends Equatable {
  final String id;
  final String title;
  final String? description;
  final String ownerId;
  final String status;
  final DateTime createdAt;
  final bool isSynced;

  const WorkspaceEntity({
    required this.id,
    required this.title,
    this.description,
    required this.ownerId,
    this.status = AppStatus.active,
    required this.createdAt,
    this.isSynced = true,
  });

  @override
  List<Object?> get props => [id, title, description, ownerId, status, createdAt, isSynced];
}

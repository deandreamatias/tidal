import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

/// A JSON:API resource identifier referencing a related resource.
class ResourceIdentifier extends Equatable {
  /// {@macro tidal.param.id}
  final String id;

  /// The JSON:API resource type.
  final String type;

  /// Optional metadata about the relationship.
  final Map<String, dynamic>? meta;

  const ResourceIdentifier({required this.id, required this.type, this.meta});

  factory ResourceIdentifier.fromJson(Map<String, dynamic> json) {
    return ResourceIdentifier(
      id: pick(json, 'id').required().asStringOrThrow(),
      type: pick(json, 'type').required().asStringOrThrow(),
      meta: pick(json, 'meta').asMapOrNull<String, dynamic>(),
    );
  }

  @override
  List<Object?> get props => [id, type, meta];
}

import 'package:equatable/equatable.dart';

/// A JSON:API resource identifier referencing a related resource.
class ResourceIdentifier extends Equatable {
  /// {@macro tidal.param.id}
  final String id;

  /// The JSON:API resource type.
  final String type;

  /// Optional metadata about the relationship.
  final Map<String, dynamic>? meta;

  const ResourceIdentifier({
    required this.id,
    required this.type,
    this.meta,
  });

  factory ResourceIdentifier.fromJson(Map<String, dynamic> json) {
    return ResourceIdentifier(
      id: json['id'] as String? ?? '',
      type: json['type'] as String? ?? '',
      meta: json['meta'] as Map<String, dynamic>?,
    );
  }

  @override
  List<Object?> get props => [id, type, meta];
}

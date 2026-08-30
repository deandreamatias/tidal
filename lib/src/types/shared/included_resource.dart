import 'package:equatable/equatable.dart';

/// A side-loaded resource included in a JSON:API compound document.
class IncludedResource extends Equatable {
  /// {@macro tidal.param.id}
  final String id;

  /// The JSON:API resource type.
  final String type;

  /// The resource attributes as a JSON:API attributes object.
  final Map<String, dynamic> attributes;

  const IncludedResource({
    required this.id,
    required this.type,
    required this.attributes,
  });

  factory IncludedResource.fromJson(Map<String, dynamic> json) {
    return IncludedResource(
      id: json['id'] as String? ?? '',
      type: json['type'] as String? ?? '',
      attributes: json['attributes'] as Map<String, dynamic>? ?? {},
    );
  }

  @override
  List<Object?> get props => [id, type, attributes];
}

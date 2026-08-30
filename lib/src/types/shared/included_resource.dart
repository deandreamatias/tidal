import 'package:deep_pick/deep_pick.dart';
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
      id: pick(json, 'id').asStringOrNull() ?? '',
      type: pick(json, 'type').asStringOrNull() ?? '',
      attributes: pick(json, 'attributes').asMapOrEmpty<String, dynamic>(),
    );
  }

  @override
  List<Object?> get props => [id, type, attributes];
}

import 'package:equatable/equatable.dart';

import 'resource_identifier.dart';

/// A list of [ResourceIdentifier]s representing a to-many relationship.
class RelationshipData extends Equatable {
  /// The related resource identifiers.
  final List<ResourceIdentifier> data;

  const RelationshipData({required this.data});

  factory RelationshipData.fromJson(Map<String, dynamic> json) {
    final dataList =
        (json['data'] as List<dynamic>?)
            ?.map((e) => ResourceIdentifier.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    return RelationshipData(data: dataList);
  }

  @override
  List<Object?> get props => [data];
}

/// Parses the to-many relationship stored under [key] in [json].
///
/// Returns `null` when [json] has no entry for [key].
RelationshipData? relationshipDataFromJson(
  Map<String, dynamic> json,
  String key,
) {
  final relationship = json[key];
  return relationship != null
      ? RelationshipData.fromJson(relationship as Map<String, dynamic>)
      : null;
}

/// Parses the to-one relationship stored under [key] in [json].
///
/// Returns `null` when the relationship or its `data` is missing or `null`.
ResourceIdentifier? singleRelationshipIdentifierFromJson(
  Map<String, dynamic> json,
  String key,
) {
  final data = (json[key] as Map<String, dynamic>?)?['data'];
  return data != null
      ? ResourceIdentifier.fromJson(data as Map<String, dynamic>)
      : null;
}

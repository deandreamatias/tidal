import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import 'resource_identifier.dart';

/// A list of [ResourceIdentifier]s representing a to-many relationship.
class RelationshipData extends Equatable {
  /// The related resource identifiers.
  final List<ResourceIdentifier> data;

  const RelationshipData({required this.data});

  factory RelationshipData.fromJson(Map<String, dynamic> json) {
    return RelationshipData(
      data: pick(json, 'data').asListOrEmpty(
        (it) => ResourceIdentifier.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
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
  return pick(json, key).letOrNull(
    (it) => RelationshipData.fromJson(it.asMapOrThrow<String, dynamic>()),
  );
}

/// Parses the to-one relationship stored under [key] in [json].
///
/// Returns `null` when the relationship or its `data` is missing or `null`.
ResourceIdentifier? singleRelationshipIdentifierFromJson(
  Map<String, dynamic> json,
  String key,
) {
  return pick(json, key, 'data').letOrNull(
    (it) => ResourceIdentifier.fromJson(it.asMapOrThrow<String, dynamic>()),
  );
}

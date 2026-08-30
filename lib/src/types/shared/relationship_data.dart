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

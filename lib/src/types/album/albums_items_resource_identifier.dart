import 'package:equatable/equatable.dart';

/// The resource identifier of an album item.
class AlbumsItemsResourceIdentifier extends Equatable {
  /// The identifier of the item.
  final String id;

  /// The type of the item, e.g. `tracks`.
  final String type;

  /// Additional metadata about the item.
  final AlbumsItemsMeta? meta;

  const AlbumsItemsResourceIdentifier({
    required this.id,
    required this.type,
    this.meta,
  });

  factory AlbumsItemsResourceIdentifier.fromJson(Map<String, dynamic> json) {
    return AlbumsItemsResourceIdentifier(
      id: json['id'] as String,
      type: json['type'] as String,
      meta: json['meta'] != null
          ? AlbumsItemsMeta.fromJson(json['meta'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  List<Object?> get props => [id, type, meta];
}

/// Metadata of an album item.
class AlbumsItemsMeta extends Equatable {
  /// The track number of the item within its volume.
  final int? trackNumber;

  /// The volume number of the item.
  final int? volumeNumber;

  /// The cursor for this item.
  final String? itemCursor;

  /// Information about the replacement of the item.
  final Map<String, dynamic>? replacement;

  const AlbumsItemsMeta({
    this.trackNumber,
    this.volumeNumber,
    this.itemCursor,
    this.replacement,
  });

  factory AlbumsItemsMeta.fromJson(Map<String, dynamic> json) {
    return AlbumsItemsMeta(
      trackNumber: json['trackNumber'] as int?,
      volumeNumber: json['volumeNumber'] as int?,
      itemCursor: json['itemCursor'] as String?,
      replacement: json['replacement'] as Map<String, dynamic>?,
    );
  }

  @override
  List<Object?> get props => [
    trackNumber,
    volumeNumber,
    itemCursor,
    replacement,
  ];
}

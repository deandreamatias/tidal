import 'package:deep_pick/deep_pick.dart';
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
      id: pick(json, 'id').required().asStringOrThrow(),
      type: pick(json, 'type').required().asStringOrThrow(),
      meta: pick(json, 'meta').letOrNull(
        (it) => AlbumsItemsMeta.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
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
      trackNumber: pick(json, 'trackNumber').asIntOrNull(),
      volumeNumber: pick(json, 'volumeNumber').asIntOrNull(),
      itemCursor: pick(json, 'itemCursor').asStringOrNull(),
      replacement: pick(json, 'replacement').asMapOrNull<String, dynamic>(),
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

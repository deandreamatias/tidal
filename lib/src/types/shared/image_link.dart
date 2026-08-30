import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

/// Dimensions of an image resource.
class ImageLinkMeta extends Equatable {
  /// The width of the image in pixels.
  final int width;

  /// The height of the image in pixels.
  final int height;

  const ImageLinkMeta({required this.width, required this.height});

  factory ImageLinkMeta.fromJson(Map<String, dynamic> json) {
    return ImageLinkMeta(
      width: pick(json, 'width').asIntOrNull() ?? 0,
      height: pick(json, 'height').asIntOrNull() ?? 0,
    );
  }

  @override
  List<Object?> get props => [width, height];
}

/// A link to an image resource with size metadata.
class ImageLink extends Equatable {
  /// The URL of the image.
  final String href;

  /// The dimensions of the image.
  final ImageLinkMeta meta;

  const ImageLink({required this.href, required this.meta});

  factory ImageLink.fromJson(Map<String, dynamic> json) {
    return ImageLink(
      href: pick(json, 'href').asStringOrNull() ?? '',
      meta:
          pick(json, 'meta').letOrNull(
            (it) => ImageLinkMeta.fromJson(it.asMapOrThrow<String, dynamic>()),
          ) ??
          const ImageLinkMeta(width: 0, height: 0),
    );
  }

  @override
  List<Object?> get props => [href, meta];
}

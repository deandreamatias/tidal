import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

import 'catalog_enums.dart';

/// Metadata for an external link.
class ExternalLinkMeta extends Equatable {
  /// The type of the external link.
  final ExternalLinkMetaType? type;

  const ExternalLinkMeta({this.type});

  factory ExternalLinkMeta.fromJson(Map<String, dynamic> json) {
    return ExternalLinkMeta(
      type: enumFromName(ExternalLinkMetaType.values, pick(json, 'type').value),
    );
  }

  @override
  List<Object?> get props => [type];
}

/// An external link associated with a resource.
class ExternalLink extends Equatable {
  /// The URL of the external link.
  final String href;

  /// Metadata describing the link type.
  final ExternalLinkMeta meta;

  const ExternalLink({required this.href, required this.meta});

  factory ExternalLink.fromJson(Map<String, dynamic> json) {
    return ExternalLink(
      href: pick(json, 'href').required().asStringOrThrow(),
      meta: pick(json, 'meta').required().letOrThrow(
        (it) => ExternalLinkMeta.fromJson(it.asMapOrThrow<String, dynamic>()),
      ),
    );
  }

  @override
  List<Object?> get props => [href, meta];
}

import 'package:deep_pick/deep_pick.dart';
import 'package:equatable/equatable.dart';

/// Copyright information for a resource.
///
/// See also:
/// - [AlbumsAttributes]
/// - [TracksAttributes]
/// - [VideosAttributes]
class Copyright extends Equatable {
  /// The copyright text.
  final String text;

  const Copyright({required this.text});

  factory Copyright.fromJson(Map<String, dynamic> json) {
    return Copyright(text: pick(json, 'text').required().asStringOrThrow());
  }

  @override
  List<Object?> get props => [text];
}

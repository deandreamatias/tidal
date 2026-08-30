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
    return Copyright(text: json['text'] as String? ?? '');
  }

  @override
  List<Object?> get props => [text];
}

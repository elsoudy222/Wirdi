import 'package:equatable/equatable.dart';

/// Signed-in user profile.
///
/// `isDemo` is true while no Supabase project is configured (M1):
/// the profile lives on this device only and is never synced.
/// `photoPath` is a local file path in demo mode; uploading it to
/// cloud storage happens in a later stage.
class UserProfile extends Equatable {
  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.avatarIndex = 0,
    this.photoPath,
    this.isDemo = false,
  });

  final String id;
  final String name;
  final String email;

  /// Index into the 5 built-in avatars; ignored when [photoPath] is set.
  final int avatarIndex;
  final String? photoPath;
  final bool isDemo;

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    int? avatarIndex,
    String? photoPath,
    bool? isDemo,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarIndex: avatarIndex ?? this.avatarIndex,
      photoPath: photoPath ?? this.photoPath,
      isDemo: isDemo ?? this.isDemo,
    );
  }

  @override
  List<Object?> get props => [id, name, email, avatarIndex, photoPath, isDemo];
}

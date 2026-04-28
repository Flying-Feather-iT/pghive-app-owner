class UserProfile {
  final String name;
  final String email;
  final String mobile;
  final String photoUrl;
  final String? password;

  UserProfile({
    required this.name,
    required this.email,
    required this.mobile,
    required this.photoUrl,
    this.password,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? mobile,
    String? photoUrl,
    String? password,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      photoUrl: photoUrl ?? this.photoUrl,
      password: password ?? this.password,
    );
  }
}

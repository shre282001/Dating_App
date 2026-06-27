class UserEntity {
  final String id;
  final String firstName;
  final String lastName;
  final String gender;
  final int age;
  final String city;
  final String country;
  final String profileImageUrl;
  final String thumbnailUrl;
  final String email;
  final double matchPercent;
  final double trustPercent;
  final String replyTime;
  final String occupation;
  final String height;
  final String relationshipGoal;
  final bool isOnline;
  final double distanceKm;

  const UserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.age,
    required this.city,
    required this.country,
    required this.profileImageUrl,
    required this.thumbnailUrl,
    required this.email,
    required this.matchPercent,
    required this.trustPercent,
    required this.replyTime,
    required this.occupation,
    required this.height,
    required this.relationshipGoal,
    required this.isOnline,
    required this.distanceKm,
  });

  String get fullName => '$firstName $lastName';
  String get displayName => firstName;
}

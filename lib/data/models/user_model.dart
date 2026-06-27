import 'dart:math';
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.gender,
    required super.age,
    required super.city,
    required super.country,
    required super.profileImageUrl,
    required super.thumbnailUrl,
    required super.email,
    required super.matchPercent,
    required super.trustPercent,
    required super.replyTime,
    required super.occupation,
    required super.height,
    required super.relationshipGoal,
    required super.isOnline,
    required super.distanceKm,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final rng = Random();
    final name = json['name'] as Map<String, dynamic>;
    final location = json['location'] as Map<String, dynamic>;
    final dob = json['dob'] as Map<String, dynamic>;
    final picture = json['picture'] as Map<String, dynamic>;
    final login = json['login'] as Map<String, dynamic>;

    final occupations = [
      'Software Engineer', 'Designer', 'Content Creator', 'Doctor', 'Teacher',
      'Photographer', 'Marketing Manager', 'Entrepreneur', 'Fashion Designer',
      'Data Scientist', 'Architect', 'Chef', 'Journalist', 'Artist'
    ];
    final heights = ["5'2\"", "5'4\"", "5'5\"", "5'6\"", "5'7\"", "5'8\"", "5'9\"", "5'10\"", "6'0\"", "6'1\""];
    final goals = ['Serious relationship', 'Long-term, marriage-open', 'Casual dating', 'Friendship first', 'Still figuring out'];
    final replyTimes = ['~5m Reply', '~1h Reply', '~30m Reply', 'Quick Reply', '~2h Reply'];

    return UserModel(
      id: login['uuid'] ?? '',
      firstName: name['first'] ?? '',
      lastName: name['last'] ?? '',
      gender: json['gender'] ?? '',
      age: dob['age'] ?? 25,
      city: location['city'] ?? '',
      country: location['country'] ?? '',
      profileImageUrl: picture['large'] ?? '',
      thumbnailUrl: picture['thumbnail'] ?? '',
      email: json['email'] ?? '',
      matchPercent: 70 + rng.nextInt(28).toDouble(),
      trustPercent: 88 + rng.nextInt(11).toDouble(),
      replyTime: replyTimes[rng.nextInt(replyTimes.length)],
      occupation: occupations[rng.nextInt(occupations.length)],
      height: heights[rng.nextInt(heights.length)],
      relationshipGoal: goals[rng.nextInt(goals.length)],
      isOnline: rng.nextBool(),
      distanceKm: 1 + rng.nextInt(20).toDouble(),
    );
  }
}

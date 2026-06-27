import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

abstract class UserRemoteDatasource {
  Future<List<UserModel>> fetchUsers({int count = 20});
}

class UserRemoteDatasourceImpl implements UserRemoteDatasource {
  final http.Client client;

  UserRemoteDatasourceImpl({required this.client});

  @override
  Future<List<UserModel>> fetchUsers({int count = 20}) async {
    final response = await client.get(
      Uri.parse('https://randomuser.me/api/?results=$count'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>;
      return results.map((json) => UserModel.fromJson(json as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Failed to fetch users: ${response.statusCode}');
    }
  }
}

import '../../domain/entities/user_entity.dart';
import '../datasources/user_remote_datasource.dart';

abstract class UserRepository {
  Future<List<UserEntity>> getUsers({int count = 20});
}

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDatasource remoteDatasource;

  UserRepositoryImpl({required this.remoteDatasource});

  @override
  Future<List<UserEntity>> getUsers({int count = 20}) async {
    return await remoteDatasource.fetchUsers(count: count);
  }
}

import '../entities/user_entity.dart';
import '../../data/repositories/user_repository.dart';

class GetUsersUseCase {
  final UserRepository repository;

  GetUsersUseCase({required this.repository});

  Future<List<UserEntity>> call({int count = 20}) async {
    return repository.getUsers(count: count);
  }
}

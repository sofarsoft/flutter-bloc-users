import 'package:user_api/user_api.dart';
import '../models/user.dart';

final class UserRepository {
  UserRepository({required UserApi userApi}) : _userApi = userApi;

  final UserApi _userApi;

  Future<List<User>> getUsers() async {
    final users = await _userApi.getUsers();
    return users
        .map(
          (user) => User(
            id: user.id,
            firstName: user.firstName,
            lastName: user.lastName,
            email: user.email,
            fiscalCode: user.fiscalCode,
          ),
        )
        .toList();
  }
}

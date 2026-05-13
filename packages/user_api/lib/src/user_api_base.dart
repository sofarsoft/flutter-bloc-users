import 'models/user_dto.dart';

abstract interface class UserApi {
  Future<List<UserDTO>> getUsers();
}

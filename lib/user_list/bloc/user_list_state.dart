import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/user.dart';
part 'user_list_state.freezed.dart';

enum UserListStatus {
  loading,
  success,
  failure,
  detailsSuccess,
  detailsFailure,
  editingInProgress,
  savingFailure,
}

@freezed
class UserListState with _$UserListState {
  const UserListState({
    required this.users,
    required this.status,
    this.selectedUser,
  });
  @override
  final List<User> users;
  @override
  final User? selectedUser;
  @override
  final UserListStatus status;
}

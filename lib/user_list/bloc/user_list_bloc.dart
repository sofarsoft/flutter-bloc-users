import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/user_repository.dart';
import 'user_list_event.dart';
import 'user_list_state.dart';

class UserListBloc extends Bloc<UserListEvent, UserListState> {
  UserListBloc({required UserRepository userRepository})
    : _userRepository = userRepository,
      super(UserListState(users: [], status: UserListStatus.loading)) {
    on<UserListFetchUsersEvent>(_onUserFetch);
    on<UserListShowUserDetailsEvent>(_onShowUserDetails);
    on<UserListHideUserDetailsEvent>(_onHideUserDetails);
    on<UserListStartEditingDetailsEvent>(_onStartEditing);
    on<UserListDiscardEditChangesEvent>(_onDiscardChanges);
    on<UserListSaveEditChangesEvent>(_onSaveChanges);
  }

  final UserRepository _userRepository;

  Future<void> _onUserFetch(
    UserListFetchUsersEvent event,
    Emitter<UserListState> emit,
  ) async {
    emit(UserListState(users: [], status: UserListStatus.loading));
    try {
      final users = await _userRepository.getUsers();
      emit(UserListState(users: users, status: UserListStatus.success));
    } catch (e) {
      emit(UserListState(users: [], status: UserListStatus.failure));
    }
  }

  void _onShowUserDetails(
    UserListShowUserDetailsEvent event,
    Emitter<UserListState> emit,
  ) {
    try {
      final selectedUser = state.users.firstWhere(
        (user) => user.id == event.selectedUserId,
      );
      emit(
        UserListState(
          users: state.users,
          status: UserListStatus.detailsSuccess,
          selectedUser: selectedUser,
        ),
      );
    } catch (e) {
      emit(
        UserListState(
          users: state.users,
          status: UserListStatus.detailsFailure,
        ),
      );
    }
  }

  void _onHideUserDetails(
    UserListHideUserDetailsEvent event,
    Emitter<UserListState> emit,
  ) {
    emit(UserListState(users: state.users, status: UserListStatus.success));
  }

  void _onStartEditing(
    UserListStartEditingDetailsEvent event,
    Emitter<UserListState> emit,
  ) {
    emit(state.copyWith(status: UserListStatus.editingInProgress));
  }

  void _onDiscardChanges(
    UserListDiscardEditChangesEvent event,
    Emitter<UserListState> emit,
  ) {
    emit(state.copyWith(status: UserListStatus.detailsSuccess));
  }

  void _onSaveChanges(
    UserListSaveEditChangesEvent event,
    Emitter<UserListState> emit,
  ) {
    bool isUpdated = false;
    final updatedUsers = state.users.map((user) {
      if (user.id == event.updatedUser.id) {
        isUpdated = true;
        return event.updatedUser;
      } else {
        return user;
      }
    }).toList();

    if (isUpdated) {
      emit(UserListState(users: updatedUsers, status: UserListStatus.success));
    } else {
      emit(state.copyWith(status: UserListStatus.savingFailure));
    }
  }
}

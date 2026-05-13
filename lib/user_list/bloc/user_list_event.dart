import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/user.dart';
part 'user_list_event.freezed.dart';

@freezed
sealed class UserListEvent with _$UserListEvent {
  const factory UserListEvent.fetchUsers() = UserListFetchUsersEvent;
  const factory UserListEvent.showDetails({required String selectedUserId}) =
      UserListShowUserDetailsEvent;
  const factory UserListEvent.hideDetails() = UserListHideUserDetailsEvent;
  const factory UserListEvent.startEditingDetails() =
      UserListStartEditingDetailsEvent;
  const factory UserListEvent.discardEditChanges() =
      UserListDiscardEditChangesEvent;
  const factory UserListEvent.saveEditChanges({required User updatedUser}) =
      UserListSaveEditChangesEvent;
}

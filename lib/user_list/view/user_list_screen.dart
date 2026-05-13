import 'package:flutter/material.dart';
import '../bloc/user_list_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/user_list_event.dart';
import '../bloc/user_list_state.dart';
import '../widgets/user_list_success.dart';
import '../data/user_repository.dart';
import '../widgets/user_list.error.dart';
import '../widgets/user_read_view.dart';
import '../widgets/user_edit_form.dart';

class UserListScreen extends StatelessWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          UserListBloc(userRepository: context.read<UserRepository>())
            ..add(const UserListFetchUsersEvent()),
      child: const UserListView(),
    );
  }
}

class UserListView extends StatelessWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: BlocConsumer<UserListBloc, UserListState>(
            listener: (context, state) {
              if (state.status == UserListStatus.detailsFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('User details not found')),
                );
              }
              if (state.status == UserListStatus.savingFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Saving failed')));
              }
            },
            builder: (context, state) {
              switch (state.status) {
                case UserListStatus.loading:
                  return const CircularProgressIndicator();
                case UserListStatus.detailsFailure:
                case UserListStatus.success:
                  return UserListSuccess(
                    users: state.users,
                    onTap: (user) {
                      context.read<UserListBloc>().add(
                        UserListShowUserDetailsEvent(selectedUserId: user.id),
                      );
                    },
                  );
                case UserListStatus.detailsSuccess:
                  return UserReadView(
                    user: state.selectedUser!,
                    onCancel: () {
                      context.read<UserListBloc>().add(
                        UserListHideUserDetailsEvent(),
                      );
                    },
                    onEdit: () {
                      context.read<UserListBloc>().add(
                        UserListStartEditingDetailsEvent(),
                      );
                    },
                  );
                case UserListStatus.savingFailure:
                case UserListStatus.editingInProgress:
                  return UserEditForm(
                    user: state.selectedUser!,
                    onCancel: () {
                      context.read<UserListBloc>().add(
                        UserListDiscardEditChangesEvent(),
                      );
                    },
                    onSubmit: (user) {
                      context.read<UserListBloc>().add(
                        UserListSaveEditChangesEvent(updatedUser: user),
                      );
                    },
                  );
                case UserListStatus.failure:
                  return UserListError(
                    error: "Could not load users",
                    onRetry: () {
                      context.read<UserListBloc>().add(
                        const UserListFetchUsersEvent(),
                      );
                    },
                  );
              }
            },
          ),
        ),
      ),
    );
  }
}

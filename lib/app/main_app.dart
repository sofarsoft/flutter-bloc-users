import 'package:flutter/material.dart';
import '../user_list/data/user_repository.dart';
import '../user_list/view/user_list_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocked_user_api/mocked_user_api.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<UserRepository>(
      create: (_) => UserRepository(userApi: MockedUserApi()),
      child: const AppBody(),
    );
  }
}

class AppBody extends StatelessWidget {
  const AppBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const UserListScreen());
  }
}

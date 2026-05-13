import 'package:flutter/material.dart';
import '../models/user.dart';

class UserListSuccess extends StatelessWidget {
  const UserListSuccess({super.key, required this.users, required this.onTap});
  final List<User> users;
  final ValueSetter<User> onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) =>
          _UserListCard(user: users[index], onTap: onTap),
    );
  }
}

class _UserListCard extends StatelessWidget {
  const _UserListCard({required this.user, required this.onTap});

  final User user;
  final ValueSetter<User> onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        isThreeLine: true,
        title: Text('${user.firstName} ${user.lastName}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(user.email), Text(user.fiscalCode)],
        ),
        onTap: () => onTap(user),
      ),
    );
  }
}

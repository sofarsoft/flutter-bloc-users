import 'package:flutter/material.dart';
import '../models/user.dart';
import 'button_row.dart';
import 'user_detail_scaffold.dart';

class UserReadView extends StatelessWidget {
  const UserReadView({
    required this.user,
    required this.onCancel,
    required this.onEdit,
    super.key,
  });
  final User user;
  final VoidCallback onCancel;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return UserDetailScaffold(
      child: Column(
        children: [
          _DetailRow(label: 'Nome', value: user.firstName),
          _DetailRow(label: 'Cognome', value: user.lastName),
          _DetailRow(label: 'Codice fiscale', value: user.fiscalCode),
          _DetailRow(label: 'Email', value: user.email),
          ButtonRow(
            leftLabel: 'Indietro',
            rightLabel: 'Modifica',
            leftOnPressed: onCancel,

            rightOnPressed: onEdit,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: Theme.of(context).textTheme.labelLarge),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

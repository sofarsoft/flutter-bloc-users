import 'package:flutter/material.dart';
import 'button_row.dart';
import '../models/user.dart';
import 'user_detail_scaffold.dart';

class UserEditForm extends StatefulWidget {
  const UserEditForm({
    required this.user,
    required this.onCancel,
    required this.onSubmit,
    super.key,
  });

  final User user;
  final VoidCallback onCancel;
  final ValueChanged<User> onSubmit;

  @override
  State<UserEditForm> createState() => _UserEditFormState();
}

class _UserEditFormState extends State<UserEditForm> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _fiscalCodeController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: widget.user.firstName);
    _lastNameController = TextEditingController(text: widget.user.lastName);
    _emailController = TextEditingController(text: widget.user.email);
    _fiscalCodeController = TextEditingController(text: widget.user.fiscalCode);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _fiscalCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UserDetailScaffold(
      child: Column(
        spacing: 16,
        children: [
          _FormFields(
            firstNameController: _firstNameController,
            lastNameController: _lastNameController,
            emailController: _emailController,
            fiscalCodeController: _fiscalCodeController,
          ),
          ButtonRow(
            leftLabel: 'Annulla',
            rightLabel: 'Salva modifiche',
            leftOnPressed: widget.onCancel,
            rightOnPressed: () {
              widget.onSubmit(
                User(
                  id: widget.user.id,
                  firstName: _firstNameController.text,
                  lastName: _lastNameController.text,
                  email: _emailController.text,
                  fiscalCode: _fiscalCodeController.text,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FormFields extends StatelessWidget {
  const _FormFields({
    required TextEditingController firstNameController,
    required TextEditingController lastNameController,
    required TextEditingController emailController,
    required TextEditingController fiscalCodeController,
  }) : _firstNameController = firstNameController,
       _lastNameController = lastNameController,
       _emailController = emailController,
       _fiscalCodeController = fiscalCodeController;

  final TextEditingController _firstNameController;
  final TextEditingController _lastNameController;
  final TextEditingController _emailController;
  final TextEditingController _fiscalCodeController;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        TextField(
          controller: _firstNameController,
          decoration: InputDecoration(labelText: 'Nome'),
        ),
        TextField(
          controller: _lastNameController,
          decoration: InputDecoration(labelText: 'Cognome'),
        ),
        TextField(
          controller: _fiscalCodeController,
          decoration: InputDecoration(labelText: 'Codice fiscale'),
        ),
        TextField(
          controller: _emailController,
          decoration: InputDecoration(labelText: 'Email'),
        ),
      ],
    );
  }
}

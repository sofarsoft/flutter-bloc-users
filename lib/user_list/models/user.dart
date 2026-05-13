import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

@freezed
final class User with _$User {
  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.fiscalCode,
  });
  
  @override
  final String id;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String email;
  @override
  final String fiscalCode;
}

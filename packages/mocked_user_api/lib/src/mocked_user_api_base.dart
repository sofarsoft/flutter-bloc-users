import 'dart:convert';

import 'package:user_api/user_api.dart';

final class MockedUserApi implements UserApi {
  static const _rawJson = '''
[
  {
    "id": "1",
    "firstName": "Marco",
    "lastName": "Rossi",
    "email": "marco.rossi@example.com",
    "fiscalCode": "RSSMRC85M15H5XXX"
  },
  {
    "id": "2",
    "firstName": "Giulia",
    "lastName": "Bianchi",
    "email": "giulia.bianchi@example.com",
    "fiscalCode": "BNCGLI92C42F2XXX"
  },
  {
    "id": "3",
    "firstName": "Alessandro",
    "lastName": "Verdi",
    "email": "a.verdi@example.com",
    "fiscalCode": "VRDLSN78A01L2XXX"
  },
  {
    "id": "4",
    "firstName": "Francesca",
    "lastName": "Romano",
    "email": "francesca.romano@example.com",
    "fiscalCode": "RMNFNC88D55H5XXX"
  },
  {
    "id": "5",
    "firstName": "Luca",
    "lastName": "Conti",
    "email": "luca.conti@example.com",
    "fiscalCode": "CNTLCU91H12A66XXX"
  },
  {
    "id": "6",
    "firstName": "Elena",
    "lastName": "Ferrari",
    "email": "e.ferrari@example.com",
    "fiscalCode": "FRRLNE95E50B3XXX"
  },
  {
    "id": "7",
    "firstName": "Matteo",
    "lastName": "Ricci",
    "email": "matteo.ricci@example.com",
    "fiscalCode": "RCCMTT87P03H5XXX"
  },
  {
    "id": "8",
    "firstName": "Sofia",
    "lastName": "Marino",
    "email": "sofia.marino@example.com",
    "fiscalCode": "MRNSFO03A41F8XXX"
  },
  {
    "id": "9",
    "firstName": "Andrea",
    "lastName": "Lombardi",
    "email": "andrea.lombardi@example.com",
    "fiscalCode": "LMBNDR82B16L68XXX"
  },
  {
    "id": "10",
    "firstName": "Chiara",
    "lastName": "Galli",
    "email": "chiara.galli@example.com",
    "fiscalCode": "GLLCHR99L71H5XXX"
  }
]
''';

  @override
  Future<List<UserDTO>> getUsers() async {
    final decoded = jsonDecode(_rawJson);
    return (decoded as List)
        .map((e) => UserDTO.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp2/data/models/app_user.dart';

void main() {
  group('AppUser.fromMap', () {
    test('reads a birthday stored as a Firestore Timestamp', () {
      final user = AppUser.fromMap('user1', {
        'password': 'secret',
        'birthday': Timestamp.fromDate(DateTime(1990, 5, 14)),
        'address': '1 rue de Paris',
        'postalCode': 75001,
        'city': 'Paris',
      });

      expect(user.birthday, '1990-05-14');
      expect(user.postalCode, '75001');
      expect(user.login, 'user1');
    });

    test('reads a birthday stored as a DateTime', () {
      final user = AppUser.fromMap('user1', {'birthday': DateTime(2001, 1, 2)});

      expect(user.birthday, '2001-01-02');
    });

    test('keeps a birthday stored as a String', () {
      final user = AppUser.fromMap('user1', {'birthday': '14/05/1990'});

      expect(user.birthday, '14/05/1990');
    });

    test('defaults missing fields to empty strings', () {
      final user = AppUser.fromMap('user1', {});

      expect(user.password, '');
      expect(user.birthday, '');
      expect(user.address, '');
      expect(user.postalCode, '');
      expect(user.city, '');
    });
  });

  group('AppUser.toMap', () {
    test('omits the login because it is the document id', () {
      const user = AppUser(
        login: 'user1',
        password: 'secret',
        birthday: '1990-05-14',
        address: '1 rue de Paris',
        postalCode: '75001',
        city: 'Paris',
      );

      expect(user.toMap().containsKey('login'), isFalse);
      expect(user.toMap()['birthday'], '1990-05-14');
    });
  });
}

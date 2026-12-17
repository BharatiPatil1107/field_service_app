import 'package:flutter_test/flutter_test.dart';
import 'package:field_service/features/authentication/repositories/auth_repository.dart';

void main() {
  late MockAuthRepository repository;

  setUp(() {
    repository = MockAuthRepository();
  });

  group('MockAuthRepository Tests', () {
    test('login with valid demo credentials returns Rajesh Kumar technician', () async {
      final user = await repository.login('demo@fieldserv.com', 'demo123');
      expect(user.id, equals('TECH001'));
      expect(user.name, equals('Rajesh Kumar'));
      expect(user.email, equals('rajesh@fieldserv.com'));
      expect(user.role, equals('Field Technician'));
    });

    test('login with secondary rajesh email also succeeds', () async {
      final user = await repository.login('rajesh@fieldserv.com', 'demo123');
      expect(user.id, equals('TECH001'));
      expect(user.name, equals('Rajesh Kumar'));
    });

    test('login with dynamic valid email generates valid technician model', () async {
      final user = await repository.login('amit@fieldserv.com', 'password123');
      expect(user.name, equals('Amit'));
      expect(user.email, equals('amit@fieldserv.com'));
    });

    test('login with invalid credentials throws exception', () async {
      expect(
        () => repository.login('invalid-user', '123'),
        throwsA(isA<Exception>()),
      );
    });

    test('demoLogin always returns static demo technician', () async {
      final user = await repository.demoLogin();
      expect(user, equals(MockAuthRepository.demoTechnician));
      expect(user.designation, equals('Senior Technician'));
    });

    test('sendPasswordReset succeeds with valid email', () async {
      final result = await repository.sendPasswordReset('technician@example.com');
      expect(result, isTrue);
    });

    test('sendPasswordReset throws on invalid email', () async {
      expect(
        () => repository.sendPasswordReset(''),
        throwsA(isA<Exception>()),
      );
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:field_service/core/utils/validators.dart';

void main() {
  group('Validators Unit Tests', () {
    test('required validator validates empty and non-empty inputs', () {
      expect(Validators.required(null), isNotNull);
      expect(Validators.required(''), isNotNull);
      expect(Validators.required('   '), isNotNull);
      expect(Validators.required('valid input'), isNull);
    });

    test('email validator validates standard email formats', () {
      expect(Validators.email(null), isNotNull);
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('not-an-email'), isNotNull);
      expect(Validators.email('missing@domain'), isNotNull);
      expect(Validators.email('user@example.com'), isNull);
      expect(Validators.email('rajesh.kumar@fieldserv.in'), isNull);
    });

    test('password validator validates length requirement', () {
      expect(Validators.password(null), isNotNull);
      expect(Validators.password(''), isNotNull);
      expect(Validators.password('12345'), isNotNull);
      expect(Validators.password('123456'), isNull);
      expect(Validators.password('securePassword123'), isNull);
    });

    test('phone validator validates 10-digit phone format', () {
      expect(Validators.phone(null), isNotNull);
      expect(Validators.phone('123'), isNotNull);
      expect(Validators.phone('abcdefghij'), isNotNull);
      expect(Validators.phone('9876543210'), isNull);
    });

    test('minLength validator validates minimum string length', () {
      expect(Validators.minLength('ab', 3), isNotNull);
      expect(Validators.minLength('abc', 3), isNull);
      expect(Validators.minLength('abcd', 3), isNull);
    });
  });
}

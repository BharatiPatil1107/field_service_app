import '../models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> login(String email, String password);
  Future<UserModel> demoLogin();
  Future<bool> sendPasswordReset(String email);
  Future<void> logout();
  Future<UserModel?> getSavedUser();
}

class MockAuthRepository implements AuthRepository {
  // Static demo user - Senior Technician based in Ahmedabad
  static const UserModel demoTechnician = UserModel(
    id: 'TECH001',
    name: 'Rajesh Kumar',
    email: 'rajesh@fieldserv.com',
    phone: '9876543210',
    role: 'Field Technician',
    designation: 'Senior Technician',
    department: 'HVAC & Electrical',
  );

  @override
  Future<UserModel> login(String email, String password) async {
    // Simulate network latency
    await Future.delayed(const Duration(milliseconds: 600));

    final cleanEmail = email.trim().toLowerCase();
    final cleanPassword = password.trim();

    if ((cleanEmail == 'demo@fieldserv.com' || cleanEmail == 'rajesh@fieldserv.com') &&
        cleanPassword == 'demo123') {
      return demoTechnician;
    }

    if (cleanEmail.contains('@') && cleanPassword.length >= 6) {
      // Accept other valid demo credentials
      final name = cleanEmail.split('@').first;
      final formattedName = name[0].toUpperCase() + name.substring(1);
      return UserModel(
        id: 'TECH_${name.toUpperCase()}',
        name: formattedName,
        email: cleanEmail,
        phone: '9876500000',
        role: 'Field Technician',
        designation: 'Field Specialist',
        department: 'Operations',
      );
    }

    throw Exception('Invalid email or password. Use demo@fieldserv.com / demo123');
  }

  @override
  Future<UserModel> demoLogin() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return demoTechnician;
  }

  @override
  Future<bool> sendPasswordReset(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final cleanEmail = email.trim();
    if (cleanEmail.isEmpty || !cleanEmail.contains('@')) {
      throw Exception('Please provide a valid email address.');
    }
    return true;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
  }

  @override
  Future<UserModel?> getSavedUser() async {
    return demoTechnician;
  }
}

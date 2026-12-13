class UserAccount {
  final String firstName;
  final String lastName;
  final String contact;
  final String birthday;
  final String gender;
  final String password;

  const UserAccount({
    required this.firstName,
    required this.lastName,
    required this.contact,
    required this.birthday,
    required this.gender,
    required this.password,
  });
}

class AuthResult {
  final bool success;
  final String message;

  const AuthResult({required this.success, required this.message});
}

class AuthService {
  // Stores registered accounts in memory, keyed by lowercase email/mobile.
  static final Map<String, UserAccount> _users = {};
  static UserAccount? currentUser;

  static AuthResult signUp({
    required String firstName,
    required String lastName,
    required String contact,
    required String birthday,
    required String gender,
    required String password,
  }) {
    final cleanFirst = firstName.trim();
    final cleanLast = lastName.trim();
    final cleanContact = contact.trim().toLowerCase();

    if (cleanFirst.isEmpty ||
        cleanLast.isEmpty ||
        cleanContact.isEmpty ||
        password.isEmpty) {
      return const AuthResult(
        success: false,
        message: 'Please fill in all fields.',
      );
    }

    if (password.length < 6) {
      return const AuthResult(
        success: false,
        message: 'Password must be at least 6 characters.',
      );
    }

    if (_users.containsKey(cleanContact)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email or mobile already exists.',
      );
    }

    _users[cleanContact] = UserAccount(
      firstName: cleanFirst,
      lastName: cleanLast,
      contact: cleanContact,
      birthday: birthday,
      gender: gender,
      password: password,
    );

    return const AuthResult(
      success: true,
      message: 'Account created! Please log in.',
    );
  }

  static AuthResult login({
    required String contact,
    required String password,
  }) {
    final cleanContact = contact.trim().toLowerCase();

    if (cleanContact.isEmpty || password.isEmpty) {
      return const AuthResult(
        success: false,
        message: 'Please enter your email or mobile and password.',
      );
    }

    final user = _users[cleanContact];
    if (user == null || user.password != password) {
      return const AuthResult(
        success: false,
        message: 'Invalid email/mobile or password.',
      );
    }

    currentUser = user;
    return AuthResult(
      success: true,
      message: 'Welcome back, ${user.firstName}!',
    );
  }

  static void logout() {
    currentUser = null;
  }

  static void clearAll() {
    _users.clear();
    currentUser = null;
  }
}

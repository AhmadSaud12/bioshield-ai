import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStatus { unknown, loading, authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  final String? role;
  final String? userId;
  final String? userName;

  const AuthState({this.status = AuthStatus.unknown, this.role, this.userId, this.userName});

  AuthState copyWith({AuthStatus? status, String? role, String? userId, String? userName}) {
    return AuthState(
      status: status ?? this.status,
      role: role ?? this.role,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  static const Map<String, Map<String, String>> _demoCredentials = {
    'worker': {'id': 'worker1', 'pin': '1234', 'name': 'Arjun Kumar'},
    'vet': {'id': 'vet1', 'pin': '1234', 'name': 'Dr. Meera'},
    'manager': {'id': 'manager1', 'pin': '1234', 'name': 'Rohit Sharma'},
  };

  Future<bool> login(String role, String id, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future.delayed(const Duration(milliseconds: 500));

    final creds = _demoCredentials[role];
    if (creds != null && creds['id'] == id && creds['pin'] == password) {
      state = state.copyWith(
        status: AuthStatus.authenticated,
        role: role,
        userId: id,
        userName: creds['name'],
      );
      return true;
    }

    state = state.copyWith(status: AuthStatus.unauthenticated);
    return false;
  }

  void logout() {
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

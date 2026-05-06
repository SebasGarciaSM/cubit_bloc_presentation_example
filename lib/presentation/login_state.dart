enum LoginStatus { initial, loading, success, error }

class LoginState {
  final String email;
  final String password;
  final LoginStatus status;

  const LoginState({
    this.email = '',
    this.password = '',
    this.status = LoginStatus.initial,
  });

  LoginState copyWith({
    String? email,
    String? password,
    LoginStatus? status,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      status: status ?? this.status,
    );
  }
}

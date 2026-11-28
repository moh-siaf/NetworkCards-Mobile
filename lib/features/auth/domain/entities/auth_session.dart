class AuthSession {
  const AuthSession({required this.userId, required this.token, required this.name, required this.accountType});
  final String userId;
  final String token;
  final String name;
  final String accountType;
}

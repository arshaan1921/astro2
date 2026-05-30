import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final authStateProvider = StreamProvider<bool>((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});

final userEmailProvider = FutureProvider<String?>((ref) {
  return ref.watch(authServiceProvider).currentUserEmail;
});

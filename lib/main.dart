import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/screens/auth_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    const ProviderScope(
      child: Astro2App(),
    ),
  );
}

class Astro2App extends StatelessWidget {
  const Astro2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Astro2',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const AuthWrapper(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:myapp/screens/splash/splash_screen.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'screens/login/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(
  onFinished: () async {
    // Check saved JWT token here.
    // Navigate to Home if authenticated.
    // Otherwise navigate to Login.
  },
),
      ),
    );
  }
}


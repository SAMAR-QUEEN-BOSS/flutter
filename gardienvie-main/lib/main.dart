import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'auth.dart';
import 'screens/data_screen.dart';
import 'screens/home_screen.dart';
import 'screens/SignUp_screen.dart';
import 'screens/signin_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDuMIjclyxvRhWRaQDrBQiBKkZVirV6qqU",
      appId: "1:804262598119:android:1fe601de6802ab9f6d1942",
      messagingSenderId: "804262598119",
      projectId: "gardienvie-sh",
      storageBucket: "gardienvie-sh.appspot.com",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GardienVie',
      // home: HomeScreen(),
      initialRoute: Auth.screenRoute,
      routes: {
        SignInScreen.screenRoute: (context) => const SignInScreen(),
        SignUpScreen.screenRoute: (context) => const SignUpScreen(),
        HomeScreen.screenRoute: (context) => const HomeScreen(),
        Auth.screenRoute: (context) => const Auth(),
        DataScreen.screenRoute: (ctx) => DataScreen(),
      },
    );
  }
}

// lib/main.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// Import all your pages and providers
import 'package:first_wtf_app/pages/onboarding_page.dart';
import 'package:first_wtf_app/pages/login_page.dart';
import 'package:first_wtf_app/pages/signup_page.dart';
import 'package:first_wtf_app/pages/forgot_password_page.dart';
import 'package:first_wtf_app/pages/profile_page.dart';
import 'package:first_wtf_app/widgets/bottom_navigation.dart'; // This one is important!
import 'package:first_wtf_app/provider/hospital_notifier.dart';
import 'package:first_wtf_app/provider/user_notifier.dart';

void main() async {
  // Your main function might have other setup code, which is fine.
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // Using MultiProvider is cleaner
      providers: [
        ChangeNotifierProvider(create: (context) => HospitalNotifier()),
        ChangeNotifierProvider(create: (context) => UserNotifier()),
      ],
      child: MaterialApp(
        title: 'Save A Life',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          textTheme: GoogleFonts.robotoTextTheme(),
        ),
        debugShowCheckedModeBanner: false,

        // --- THIS IS THE HACK ---
        // We are ignoring the routes and initialRoute for now,
        // and telling the app that the home screen IS the BottomNavigation widget.
        // The BottomNavigation widget will then show our HomePage.
        home: BottomNavigation(),

        // We keep the routes here so we can use them later for navigation.
        routes: {
          '/o': (context) => OnboardingPage(),
          '/home': (context) => BottomNavigation(),
          '/login': (context) => LoginPage(),
          '/signup': (context) => SignupPage(),
          '/forgot': (context) => ForgotPasswordPage(),
          '/profile': (context) => ProfilePage(),
        },
      ),
    );
  }
}

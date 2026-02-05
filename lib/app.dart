import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:taskmanager/ui/screens/Update_profile.dart';
import 'package:taskmanager/ui/screens/add_new_task.dart';
import 'package:taskmanager/ui/screens/bottom_nav_bar.dart';
import 'package:taskmanager/ui/screens/emailinput.dart';
import 'package:taskmanager/ui/screens/joinwithus.dart';
import 'package:taskmanager/ui/screens/pin_verify.dart';
import 'package:taskmanager/ui/screens/set_password.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';
import 'package:taskmanager/ui/screens/splash_screen.dart';

class TaskManagerApp extends StatelessWidget {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey, // attach the global key here
      theme: ThemeData(
        primaryColor: Colors.green,
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          fillColor: Colors.white,
          filled: true,
          hintStyle: TextStyle(color: Colors.grey),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
          errorBorder: OutlineInputBorder(borderSide: BorderSide.none),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            fixedSize: const Size.fromWidth(double.maxFinite),
            padding: const EdgeInsets.symmetric(vertical: 8),
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: Colors.grey),
        ),
      ),
      initialRoute: SplashScreen.name,
      routes: {
        SplashScreen.name: (context) => const SplashScreen(),
        SignInScreen.name: (context) => const SignInScreen(),
        SetPassword.name: (context) =>  SetPassword(),
        PinVerify.name: (context) => PinVerify(),
        Emailinput.name: (context) => Emailinput(),
        Joinwithus.name: (context) =>  Joinwithus(),
        BottomNavBar.name: (context) =>  BottomNavBar(),
        AddNewTask.name: (context) => const AddNewTask(),
        UpdateProfile.name: (context) => const UpdateProfile(),
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskmanager/ui/controllers/auth_controllers.dart';
import 'package:taskmanager/ui/screens/bottom_nav_bar.dart';
import 'package:taskmanager/ui/screens/emailinput.dart';
import 'package:taskmanager/ui/screens/joinwithus.dart';
import 'package:taskmanager/ui/screens/set_password.dart';
import 'package:taskmanager/ui/screens/sign_in_screen.dart';
import 'package:taskmanager/ui/utils/assetpath.dart';
import 'package:taskmanager/ui/widgets/background_image.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String name = '/';
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState(){
    super.initState();
    _movetoNewScreen();
  }
  Future<void> _movetoNewScreen() async {
    await Future.delayed(Duration(seconds: 2));
    bool isloggedin = await AuthController.isUserLoggedIn();
    if(isloggedin){
      Navigator.pushReplacementNamed(context,BottomNavBar.name);
    }
    else{
      Navigator.pushReplacementNamed(context,SignInScreen.name);

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          BackgroundImage(child: Center(child: SvgPicture.asset(AssetPath.logoSvg)))
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:taskmanager/ui/controllers/splash_controller.dart';
import 'package:taskmanager/ui/utils/assetpath.dart';
import 'package:taskmanager/ui/widgets/background_image.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const String name = '/';

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());

    return Scaffold(
      body: BackgroundImage(
        child: Center(
          child: SvgPicture.asset(AssetPath.logoSvg),
        ),
      ),
    );
  }
}

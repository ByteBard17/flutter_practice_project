import 'package:flutter/material.dart';
import 'package:flutter_project/ui/controller/auth_controller.dart';
import 'package:flutter_project/ui/screens/background_screen.dart';
import 'package:flutter_project/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:flutter_project/ui/screens/sign_in_screen.dart';
import 'package:flutter_project/ui/utils/asset_paths.dart';
import 'package:flutter_svg/svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String name='/';
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}


class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    
    super.initState();
    movetonextscreen();
  }
Future<void> movetonextscreen()async{
  await Future.delayed(Duration(seconds: 2));
  if(await AuthController.isUserAlreadyLoggedIn()){
    await AuthController.getUserData();  // ✅ Added await
    if(AuthController.user != null) {    // ✅ Added check
      Navigator.pushNamedAndRemoveUntil(context, MainBottomNavHolderScreen.name, (predicate)=>false);
    } else {
      Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate)=>false);
    }
  } else {
    Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate)=>false);  // ✅ Added else
  }
}
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: BackgroundScreen(
        child: Center(
          child: SvgPicture.asset(AssetPaths.logoSvg),)),
          );
  }
}
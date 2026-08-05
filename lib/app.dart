import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/add_task_screen.dart';
import 'package:flutter_project/ui/screens/forgot_pass_email_screen.dart';
import 'package:flutter_project/ui/screens/forgot_pass_verify_otp_screen.dart';
import 'package:flutter_project/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:flutter_project/ui/screens/new_pass_set_screen.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/ui/screens/sign_in_screen.dart';
import 'package:flutter_project/ui/screens/sign_up_screen.dart';
import 'package:flutter_project/ui/screens/splash_screen.dart';
import 'package:flutter_project/ui/screens/update_profile_screen.dart';

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});
  
  static final GlobalKey<NavigatorState> navigatorkey=GlobalKey<NavigatorState>();
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 24),
          bodyMedium: TextStyle(color: Colors.grey,fontSize: 14),
          labelLarge: TextStyle(color: Colors.grey)
        ),
        colorSchemeSeed: Colors.green,
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(color: Colors.grey),
          contentPadding: EdgeInsets.symmetric(horizontal: 16),
          fillColor: Colors.white,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            padding: EdgeInsets.symmetric(vertical: 18),
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
            ),
          ),
        ),
      scaffoldBackgroundColor: Colors.green.shade50,
      ),
      
      initialRoute:SplashScreen.name,
      routes: <String, WidgetBuilder>{
        SplashScreen.name: (_) => SplashScreen(),
        SignInScreen.name: (_) => SignInScreen(),
        SignUpScreen.name: (_) => SignUpScreen(),
        ForgotPassEmailScreen.name: (_) => ForgotPassEmailScreen(),
        ForgotPassVerifyOtpScreen.name: (_)=>ForgotPassVerifyOtpScreen(),
        NewPassSetScreen.name:(_)=> NewPassSetScreen(),
        MainBottomNavHolderScreen.name:(_)=>MainBottomNavHolderScreen(),
        NewTaskListScreen.name:(_)=>NewTaskListScreen(),
        AddTaskScreen.name:(_)=>AddTaskScreen(),
        UpdateProfileScreen.name:(_)=>UpdateProfileScreen()
      },
    );
  }
}

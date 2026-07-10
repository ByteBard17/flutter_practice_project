import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/sign_in_screen.dart';
import 'package:flutter_project/ui/screens/sign_up_screen.dart';
import 'package:flutter_project/ui/screens/splash_screen.dart';
class TaskManager extends StatelessWidget {
  const TaskManager({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        inputDecorationTheme: InputDecorationTheme(
                  hintStyle: TextStyle(
                    color: Colors.grey,
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none
                  ),    
              ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
                fixedSize: Size.fromWidth(double.maxFinite),
                padding: EdgeInsets.symmetric(vertical: 18)  ,
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13)
                )
                ),
        )
      ),
      initialRoute: '/',
      routes: <String,WidgetBuilder>{
        SplashScreen.name:(_)=> SplashScreen(),
        SignInScreen.name:(_)=> SignInScreen(),
        SignUpScreen.name:(_)=> SignUpScreen(),
      
      }
    );
  }
}
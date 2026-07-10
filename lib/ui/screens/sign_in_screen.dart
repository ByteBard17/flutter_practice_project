import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/background_screen.dart';
import 'package:flutter_project/ui/screens/sign_up_screen.dart';

class SignInScreen extends StatefulWidget {

  static const String name='/sign-in';

  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {


  @override
  Widget build(BuildContext context) {
    return BackgroundScreen(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            SizedBox(height: 56,),
            Text(
              'Get Started With',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
            ),
            SizedBox(height: 10,),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Email',
              ),
            ),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Password'
              ),
            ),
            SizedBox(height: 20,),
            Center(
              child: FilledButton(
                onPressed: _onTapSignInButton,
               child: Icon(Icons.arrow_circle_right_outlined)),
            ),
            SizedBox(height: 20,),
            Center(child: TextButton(onPressed: _onTapForgotPasswordButton, child: Text('Forgot Password?',style: TextStyle(color: Colors.grey),))),
            Center(
              child: RichText(
                text:TextSpan(
                  style: TextStyle(
                    color: Colors.grey
                  ),
                  text: "Don't have an account? ",
                  children: [
                    TextSpan(
                       style: TextStyle(
                    color: Colors.blue
                  ),
                      text: '  Sign Up',
                    recognizer: TapGestureRecognizer()
                    ..onTap=_onTapSignUpButton
                    )
                  ]
                ) ),
            )
          ],
        ),
      ),
    );
  }
  void _onTapSignInButton(){}
  void _onTapForgotPasswordButton(){}
  void _onTapSignUpButton(){
    Navigator.pushNamed(context, SignUpScreen.name);
  } 

}

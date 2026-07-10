import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/background_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name='/sign_up';

  @override
  State<SignUpScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignUpScreen> {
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
              'Join With Us',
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
                hintText: 'First Name'
              ),
            ),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Last Name'
              ),
            ),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Mobile'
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
           Center(
              child: RichText(
                text:TextSpan(
                  style: TextStyle(
                    color: Colors.grey
                  ),
                  text: "Have account? ",
                  children: [
                    TextSpan(
                       style: TextStyle(
                    color: Colors.blue
                  ),
                      text: '  Sign In',
                    recognizer: TapGestureRecognizer()
                    ..onTap=_onTapSignInButton
                    )
                  ]
                ) ),
            )
          ],
        ),
      ),
    );
  }
  void _onTapSignInButton(){
    Navigator.pop(context);
  }
  void _onTapSignUpButton(){
  
  } 

}

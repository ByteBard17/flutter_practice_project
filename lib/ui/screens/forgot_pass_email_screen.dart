import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/background_screen.dart';
import 'package:flutter_project/ui/screens/forgot_pass_verify_otp_screen.dart';
import 'package:flutter_project/ui/screens/sign_up_screen.dart';

class ForgotPassEmailScreen extends StatefulWidget {

  static const String name='/forgto-pass-email-screen';

  const ForgotPassEmailScreen({super.key});
  @override
  State<ForgotPassEmailScreen> createState() => _ForgotPassEmailScreenState();
}

class _ForgotPassEmailScreenState extends State<ForgotPassEmailScreen> {
  final _emailController=TextEditingController();
  GlobalKey<FormState> _formkey=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BackgroundScreen(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Form(
          key: _formkey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              SizedBox(height: 56,),
              Text(
                'Your Email Address',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text('A 6 digit verification pin will be sent to your email address',
              style: Theme.of(context).textTheme.labelLarge,
              ),
              SizedBox(height: 10,),
              TextFormField(
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return "Please enter your email address.";
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Email',
                ),
              ),
              SizedBox(height: 20,),
              Center(
                child: FilledButton(
                  onPressed: _onTapSubmitButton,
                 child: Icon(Icons.arrow_circle_right_outlined)),
              ),
              SizedBox(height: 20,),
              Center(
                child: RichText(
                  text:TextSpan(
                    style: TextStyle(
                      color: Colors.grey
                    ),
                    text: "Have an account? ",
                    children: [
                      TextSpan(
                         style: TextStyle(
                      color: Colors.green,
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
      ),
    );
  }
  void _onTapSignInButton(){
    Navigator.pop(context);
  }
  void _onTapSubmitButton(){
    // if(_formkey.currentState!.validate()){
    //   //call api
    // }
    Navigator.pushNamed(context, ForgotPassVerifyOtpScreen.name);
  }
}

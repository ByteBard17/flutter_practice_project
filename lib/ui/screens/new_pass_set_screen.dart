import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/background_screen.dart';
import 'package:flutter_project/ui/screens/forgot_pass_verify_otp_screen.dart';
import 'package:flutter_project/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:flutter_project/ui/screens/sign_up_screen.dart';

class NewPassSetScreen extends StatefulWidget {

  static const String name='/new-pass-set-screen';

  const NewPassSetScreen({super.key});
  @override
  State<NewPassSetScreen> createState() => _NewPassSetScreenState();
}

class _NewPassSetScreenState extends State<NewPassSetScreen> {
  final _newpasscontroller=TextEditingController();
  final _confirmpasscontroller=TextEditingController();
  final GlobalKey<FormState> _formkey=GlobalKey<FormState>();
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
                'Set Password',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text('Minimum length password 8 characters with Letter and Number combination',
              style: Theme.of(context).textTheme.labelLarge,
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: _newpasscontroller,
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return "Please enter a new password";
                  }
                  if(value!.length<6){
                      return "must have atleast 6 characters.";
                  }
                },
                decoration: InputDecoration(
                  hintText: 'New Password',
                ),
              ),
              TextFormField(
                controller: _confirmpasscontroller,
                  validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return "rewrite the password";
                  }
                  if(value!.length<6){
                      return "must have atleast 6 characters.";
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Confirm Password',
                ),
              ),
              SizedBox(height: 20,),
              Center(
                child: FilledButton(
                  onPressed: _onTapConfirmButton,
                 child: Text('Confirm')),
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
  void _onTapConfirmButton(){
    Navigator.pushNamedAndRemoveUntil(context, MainBottomNavHolderScreen.name,(predicate)=>false);
  }


}

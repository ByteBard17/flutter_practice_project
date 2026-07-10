import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/background_screen.dart';
import 'package:flutter_project/ui/screens/new_pass_set_screen.dart';
import 'package:flutter_project/ui/screens/sign_in_screen.dart';
import 'package:flutter_project/ui/screens/sign_up_screen.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class ForgotPassVerifyOtpScreen extends StatefulWidget {

  static const String name='/forgot-pass-verify-otp-screen';

  const ForgotPassVerifyOtpScreen({super.key});
  @override
  State<ForgotPassVerifyOtpScreen> createState() => _ForgotPassVerifyOtpScreenState();
}

class _ForgotPassVerifyOtpScreenState extends State<ForgotPassVerifyOtpScreen> {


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
              'Pin Verification',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text('Enter the 6 digit verification pin',
            style: Theme.of(context).textTheme.labelLarge,
            ),
            SizedBox(height: 10,),
         
            
PinInput(
  length: 6,
  builder: (context, cells) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: cells.map((cell) {
        return Container(
          width: 40,
          height: 50,
          margin: EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: cell.isFocused ? Colors.white : Colors.grey[200],
          ),
          child: Center(
            child: Text(
              cell.character ?? '',
              style: TextStyle(fontSize: 24),
            ),
          ),
        );
      }).toList(),
    );
  },
  onCompleted: (pin) => print('PIN: $pin'),
),


            SizedBox(height: 20,),
            Center(
              child: FilledButton(
                onPressed: _onTapVerifyButton,
               child: Text('Verify')),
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
    );
  }
  void _onTapSignInButton(){
    Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate)=>false);
  }
  void _onTapVerifyButton(){
    Navigator.pushReplacementNamed(context, NewPassSetScreen.name);
  }


}

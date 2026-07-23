import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/data/model/user_model.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/data/urls.dart';
import 'package:flutter_project/ui/controller/auth_controller.dart';
import 'package:flutter_project/ui/screens/background_screen.dart';
import 'package:flutter_project/ui/screens/forgot_pass_email_screen.dart';
import 'package:flutter_project/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/ui/screens/sign_up_screen.dart';
import 'package:flutter_project/widgets/snackbar.dart';

class SignInScreen extends StatefulWidget {

  static const String name='/sign-in';

  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController=TextEditingController();
  final _passwordController=TextEditingController();
  final GlobalKey<FormState> _formkey=GlobalKey<FormState>();
   bool signinprogress=false;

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
                'Get Started With',
                style: Theme.of(context).textTheme.titleLarge
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: _emailController,
                validator: (String? value){
                    if(value?.isEmpty ??true ){
                       return 'Please enter your email.';
                    }
                    if(!EmailValidator.validate(value!)){
                      return "Please enter a valid email";
                    }
                    return null;
                },
                decoration: InputDecoration(
                  hintText: 'Email',
                ),
              ),
              TextFormField(
                controller: _passwordController,
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                  return  'Please Enter your password.';
                  };
                  if(value!.length<6){
                    return 'Password must have atleast 6 characters';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Password'
                ),
              ),
              SizedBox(height: 20,),
              Center(
                child: Visibility(
                  visible: signinprogress==false,
                  replacement: Center(child: CircularProgressIndicator(),),
                  child: FilledButton(
                    onPressed: _onTapSignInButton,
                   child: Icon(Icons.arrow_circle_right_outlined)),
                ),
              ),
              SizedBox(height: 20,),
              Center(child: TextButton(onPressed: _onTapForgotPasswordButton, child: Text('Forgot Password?',style: TextStyle(color: Colors.grey),))),
              Center(
                child: RichText(
                  text:TextSpan(
                    style:Theme.of(context).textTheme.bodyMedium,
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
      ),
    );
  }
  void _onTapSignInButton(){
  
   if(_formkey.currentState!.validate()){
    _signIn();
   }
  }
  void _onTapForgotPasswordButton(){
    Navigator.pushNamed(context, ForgotPassEmailScreen.name);
  }
  void _onTapSignUpButton(){
    Navigator.pushNamed(context, SignUpScreen.name);
  } 

  Future<void> _signIn() async{
      signinprogress=true;
      setState(() {
        
      });
      Map<String,dynamic> body={
        "email":_emailController.text,
        "password":_passwordController.text,
      };
      NetworkResponse response= await NetworkCaller.postRequest(Urls.signinurl, body);
      if(response.isSuccess){
        UserModel usermodel=UserModel.fromJson(response.body['data']);
        String usertoken=response.body['token'];
        await AuthController.saveUserData(usertoken, usermodel);
        showsnackbar(context, 'Login Successfull');
        Navigator.pushNamedAndRemoveUntil(context, MainBottomNavHolderScreen.name , (predicate)=>false);

      }
      else{
        signinprogress=false;
      setState(() {});
        showsnackbar(context, response.errorMessage);
      }
      
  }

  

}

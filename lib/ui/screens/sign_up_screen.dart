import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/data/urls.dart';
import 'package:flutter_project/ui/screens/background_screen.dart';
import 'package:flutter_project/widgets/snackbar.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController emailController=TextEditingController();
  TextEditingController firstnameController=TextEditingController();
  TextEditingController lastnameController=TextEditingController();
   TextEditingController mobileController=TextEditingController();
   TextEditingController passwordController=TextEditingController();
   GlobalKey<FormState> _formkey=GlobalKey<FormState>();

  bool signupinprogress=false;

  @override
  Widget build(BuildContext context) {
    return BackgroundScreen(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              SizedBox(height: 56),
              Text('Join With Us', style: Theme.of(context).textTheme.bodyLarge),
              SizedBox(height: 10),
              TextFormField(
                controller: emailController,
                validator: (String? value){
                  if(value?.isEmpty ?? true ){
                    return "enter a valid email add:";
                  } 
                  if(EmailValidator.validate(value!)==false){
                    return 'Enter a valid Email account'; 
                  }
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(hintText: 'Email')),
              TextFormField(
                controller: firstnameController,
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return "enter your first name:";
                  } 
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(hintText: 'First Name')),
              TextFormField(
                controller: lastnameController,
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return "enter your last name:";
                  } 
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(hintText: 'Last Name')),
              TextFormField(
                controller: mobileController,
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return "enter your mobile no.:";
                  } 
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(hintText: 'Mobile')),
              TextFormField(
                controller: passwordController,
                validator: (String? value){
                  if(value?.isEmpty ?? true){
                    return "enter a strong password";
                  } 
                  if(value!.length<7){
                    return "minimum 6 characters";
                  }
                  else{
                    return null;
                  }
                },
                decoration: InputDecoration(hintText: 'Password')),
              SizedBox(height: 20),
              Center(
                child: Visibility(
                  visible: signupinprogress==false,
                  replacement: Center(
                    child: CircularProgressIndicator(),
                  ),
                  child: FilledButton(
                    onPressed: _onTapSignUpButton,
                    child: Icon(Icons.arrow_circle_right_outlined),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(color: Colors.grey),
                    text: "Have account? ",
                    children: [
                      TextSpan(
                        style: TextStyle(color: Colors.blue),
                        text: '  Sign In',
                        recognizer: TapGestureRecognizer()
                          ..onTap = _onTapSignInButton,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onTapSignInButton() {
    Navigator.pop(context);
  }

  void _onTapSignUpButton() {
    if(_formkey.currentState!.validate()){
      _signUp();
    }
    Navigator.pop(context);
  }
  Future<void> _signUp()async{
    signupinprogress=true;
    setState(() {});
    Map<String, dynamic> body ={
        "email":emailController.text,
        "firstname": firstnameController.text,
        "lastname":lastnameController.text,
        "mobile":mobileController.text,
        "password":passwordController.text,
    };
    NetworkResponse response=await NetworkCaller.postRequest(Urls.registrationurl, body);
    signupinprogress=false;
    setState(() {
    
    });
    if(response.isSuccess){
       showsnackbar(context, 'Account created successfully...!');
    cleartextfields();
    }
    else{
        showsnackbar(context, response.errorMessage);
    }
  }
  void cleartextfields(){
    emailController.clear();
    firstnameController.clear();
    lastnameController.clear();
    mobileController.clear();
    passwordController.clear();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    firstnameController.dispose();
    lastnameController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

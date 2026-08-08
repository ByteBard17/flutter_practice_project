import 'dart:convert';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/data/model/user_model.dart';
import 'package:flutter_project/data/service/network_caller.dart';
import 'package:flutter_project/ui/controller/auth_controller.dart';
import 'package:flutter_project/widgets/photo_picker.dart';
import 'package:flutter_project/widgets/tm_appbar.dart';
import 'package:image_picker/image_picker.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});
  static String name = '/update-profile-screen';
  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNamecontroller = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
 bool _updateProfileInProgress=false;
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final ImagePicker imagePicker = ImagePicker();
  XFile? _pickedImage;

  @override
  void initState() {
    super.initState();
    UserModel userModel = AuthController.user!;
    _emailController.text = userModel.email;
    _firstNamecontroller.text = userModel.firstName ?? '';
    _lastNameController.text = userModel.lastName ?? '';
    _mobileController.text = userModel.mobile ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(enableNavigation: false),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              SizedBox(height: 56),
              Text(
                'Update Profile',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              GestureDetector(
                onTap: () {
                  _pickImage();
                },
                child: photoPicker(_pickedImage),
              ),
              SizedBox(height: 10),
              TextFormField(
                enabled: false,
                controller: _emailController,
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return 'Please Enter a valid Email';
                  }
                  if (!EmailValidator.validate(value.toString())) {
                    return "Enter a Valid Email";
                  }
                },
                decoration: InputDecoration(hintText: 'Email'),
              ),
              TextFormField(
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter your first name";
                  }
                },
                controller: _firstNamecontroller,
                decoration: InputDecoration(hintText: 'First Name'),
              ),
              TextFormField(
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter your last name";
                  }
                },
                controller: _lastNameController,
                decoration: InputDecoration(hintText: 'Last Name'),
              ),
              TextFormField(
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter valid Mobile number";
                  }
                },
                controller: _mobileController,
                decoration: InputDecoration(hintText: 'Mobile'),
              ),
              TextFormField(
                obscureText: true,
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter password";
                  }
                  if (value!.length < 7) {
                    return "Password must be atleast 6 characters";
                  }
                  return null;
                },
                controller: _passwordController,
                decoration: InputDecoration(hintText: 'Password'),
              ),
              SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_right_alt_outlined),
              ),
              FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.back_hand),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    XFile? _image = await imagePicker.pickImage(source: ImageSource.gallery);
    _pickedImage = _image;
    setState(() {});
  }

  void _onTapUpdateButton() {
    if (_formkey.currentState!.validate()) {}
  }

  Future<void> _updateProfile()async{
    _updateProfileInProgress=true;
    setState(() {});

    Map<String,dynamic> requestbody={
    "email":_emailController.text,
    "firstName":_firstNamecontroller.text,
    "lastName":_lastNameController.text,
    "mobile":_mobileController.text,
};
    if(_passwordController.text.isNotEmpty){
      requestbody["password"]=_passwordController.text;
    }
    if(_pickedImage !=null){
      final Uint8List imageBytes=await _pickedImage!.readAsBytes();
      requestbody["photo"]=jsonEncode(imageBytes);
    }
    //final NetworkResponse response=await NetworkCaller.getResponse(Urls.)

  }


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.dispose();
    _firstNamecontroller.dispose();
    _lastNameController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
  }
}

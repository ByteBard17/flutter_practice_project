import 'package:flutter/material.dart';
import 'package:flutter_project/widgets/tm_appbar.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});
  static String name='/update-profile-screen';
  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(enableNavigation: false,),
      body:  Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              SizedBox(height: 56,),
              Text(
                'Update Profile',
                style: Theme.of(context).textTheme.titleLarge
              ),
              GestureDetector(
                onTap: (){},
                child: Container(
                  height: 50,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Colors.white
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      Container(
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomLeft: Radius.circular(10)
                          ),
                          color: Colors.grey
                        ),
                        child: Center(child: Text('Photo',style: TextStyle(color: Colors.white,fontSize: 20),)),
                      ),
                      Text('Select Photos',style: TextTheme.of(context).bodyMedium?.copyWith(color: Colors.black),),
                    ],
                  ),
                ),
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
              FilledButton(onPressed: (){Navigator.pop(context);}, child: Icon(Icons.arrow_right_alt_outlined))
            ],
          ),
      ),
    );
  }
}
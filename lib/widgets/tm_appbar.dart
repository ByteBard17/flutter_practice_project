import 'package:flutter/material.dart';
import 'package:flutter_project/ui/controller/auth_controller.dart';
import 'package:flutter_project/ui/screens/sign_in_screen.dart';
import 'package:flutter_project/ui/screens/update_profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
class TM_Appbar extends StatelessWidget implements PreferredSizeWidget{

  final bool enableNavigation;
  const TM_Appbar({
    super.key,this.enableNavigation=true
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.green,
      title: GestureDetector(
        onTap: enableNavigation ? (){
          Navigator.pushNamed(context, UpdateProfileScreen.name);
        }:null,
        child: Row(
          children: [
            CircleAvatar(
            ),
            SizedBox(width: 10,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AuthController.user?.fullname ?? '',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white)),
                Text(AuthController.user?.email ?? '',style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white),)
              ],
            )
          ],
        ),
      ),
      actions: [
        IconButton(onPressed: () async {
          await AuthController.clearUserData();
          Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate)=>false);
        }, icon: Icon(Icons.logout))
      ],
    );
  }
  
  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
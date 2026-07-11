import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/update_profile_screen.dart';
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
                Text('Md Sazid Hossan',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white)),
                Text('sazidhossan17@gmail.com',style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white),)
              ],
            )
          ],
        ),
      ),
    );
  }
  
  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
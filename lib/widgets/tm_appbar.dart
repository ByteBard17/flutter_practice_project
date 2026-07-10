import 'package:flutter/material.dart';
class TM_Appbar extends StatelessWidget implements PreferredSizeWidget{
  const TM_Appbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.green,
      title: Row(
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
    );
  }
  
  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
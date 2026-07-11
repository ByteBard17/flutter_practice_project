import 'package:flutter/material.dart';
import 'package:flutter_project/ui/screens/cancelled_task_list_screen.dart';
import 'package:flutter_project/ui/screens/completed_task_list_screen.dart';
import 'package:flutter_project/ui/screens/new_pass_set_screen.dart';
import 'package:flutter_project/ui/screens/new_task_list_screen.dart';
import 'package:flutter_project/ui/screens/progress_task_list_screen.dart';
import 'package:flutter_project/widgets/tm_appbar.dart';

class MainBottomNavHolderScreen extends StatefulWidget {
  static String name = '/main-bottom-nav-holder-screen';
  const MainBottomNavHolderScreen({super.key});

  @override
  State<MainBottomNavHolderScreen> createState() =>
      _MainBottomNavHolderScreenState();
}

class _MainBottomNavHolderScreenState extends State<MainBottomNavHolderScreen> {
  int _selectedIndex=0;
  final List<Widget> _screens=[
    NewTaskListScreen(),
    ProgressTaskListScreen(),
    CancelledTaskListScreen(),
      CompletedTaskListScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(),
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index){
          _selectedIndex=index;
          setState(() {
            
          });
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.new_label_outlined), label: 'New'),
          NavigationDestination(icon: Icon(Icons.timelapse), label: 'Progress'),
          NavigationDestination(icon: Icon(Icons.cancel_outlined), label: 'Cancelled'),
          NavigationDestination(icon: Icon(Icons.done), label: 'Completed'),
        ]),
    );
  }
}

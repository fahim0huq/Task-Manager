import 'package:flutter/material.dart';
import 'package:taskmanager/ui/screens/new_task_list_screen.dart';
import 'package:taskmanager/ui/widgets/app-bar.dart';
import 'package:taskmanager/ui/screens/progrss_task_screen_design.dart';
import 'package:taskmanager/ui/screens/canceled_task_screen.dart';
import 'package:taskmanager/ui/screens/completed_task_screen.dart';


class BottomNavBar extends StatefulWidget {
   BottomNavBar({super.key});
  static const String name = 'Nav-bar';
  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {

  List<Widget> _screens=[
    NewTaskListScreen(),
    ProgressTaskListScreen(),
    CompletedTaskListScreen(),
    CanceledTaskListScreen(),
  ];
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TM_Appbar(),
        body: _screens[_selectedIndex],
           bottomNavigationBar: NavigationBar(
               selectedIndex: _selectedIndex,
               onDestinationSelected: (int index){
                 _selectedIndex =index;
                 setState(() {});
               },
               destinations:
           [
             NavigationDestination(
                 icon: Icon(Icons.new_label_outlined),
                 label: 'New',
             ),

             NavigationDestination(
               icon: Icon(Icons.downloading),
               label: 'Progress',
             ),

             NavigationDestination(
               icon: Icon(Icons.signal_cellular_alt),
               label: 'Completed',
             ),

             NavigationDestination(
               icon: Icon(Icons.cancel),
               label: 'Canceled',
             ),
           ]
           ),
    );
  }
}

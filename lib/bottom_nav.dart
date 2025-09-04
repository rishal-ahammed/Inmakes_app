import 'package:edu_app/screens/admissions_screen.dart';
import 'package:edu_app/screens/dashboard_screen.dart';
import 'package:edu_app/screens/leads_screen.dart';
import 'package:edu_app/screens/profile_screen.dart';
import 'package:flutter/material.dart';


class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const DashboardPage(),
    const LeadsPage(),
    const FollowUpPage(),
    const ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
    splashColor: Colors.transparent,      // removes ripple splash
    highlightColor: Colors.transparent,   // removes grey tap highlight
    hoverColor: Colors.transparent,       // removes hover effect (desktop/web)
  ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _widgetOptions.elementAt(_selectedIndex),
        bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xFF052331),
        selectedFontSize: 11,
        unselectedLabelStyle: TextStyle(fontSize: 11),
        unselectedItemColor: Colors.grey[400],
        type: BottomNavigationBarType.fixed, 
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: "Leads"),
          BottomNavigationBarItem(icon: Icon(Icons.table_rows_rounded), label: "Status"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        onTap: _onItemTapped,
      ),
      ),
    );
  }
}

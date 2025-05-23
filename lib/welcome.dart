import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:warsi_admin/OrderManagement.dart';
import 'package:warsi_admin/UserManagement.dart';
import 'package:warsi_admin/productManagement.dart';
import 'dashboard.dart';
import 'welcome.dart';


class Welcome extends StatefulWidget {
  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  int _selectedIndex = 0;
  List<Widget> _widgetOptions = <Widget>[
    DashboardScreen(),
    OrderManagementScreen(),
    ProductManagementScreen(),
    UserManagementScreen(),



  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(.1),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: GNav(
              gap: 8,
              iconSize: 24,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              duration: Duration(milliseconds: 800),
              tabBackgroundColor: Colors.white,
              tabs: [
                GButton(
                  icon: Icons.dashboard,
                  text: 'DashBoard',
                  iconColor: Colors.white,
                ),
                GButton(
                  icon: Icons.list,
                  text: 'Order management',
                  iconColor: Colors.white,
                ),
                GButton(
                  icon: Icons.request_page_outlined,
                  text: 'Product Management',
                  iconColor: Colors.white,
                ),

                GButton(
                  icon: Icons.perm_identity,
                  text: 'User Management',
                  iconColor: Colors.white,
                ),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}

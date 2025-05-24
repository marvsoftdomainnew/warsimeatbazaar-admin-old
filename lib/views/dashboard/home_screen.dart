import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:warsi_admin/views/activevenders.dart';
import 'package:warsi_admin/views/delete/deletedvendors.dart';
import 'package:warsi_admin/views/auth/loginpage.dart';
import 'package:warsi_admin/views/auth/notification.dart';
import 'package:warsi_admin/views/profile.dart';
import 'package:warsi_admin/views/vendor/vendorsinventory.dart';
import '../vendor/Vendors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(context), // Beautiful Drawer
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Center(child: Text('Admin Dashboard',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(onPressed: (){
            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>EditProfilePage()));
          }, icon: Icon(Icons.person,color: Colors.white,))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sales Overview with Pie Chart
              Text('Sales Overview', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 200, child: _buildSalesPieChart()),

              SizedBox(height: 20),
              // Order Summary
              Text('Order Summary', style: Theme.of(context).textTheme.titleLarge),
              _buildOverviewCard('Pending Orders', '15'),
              _buildOverviewCard('Completed Orders', '120'),
              _buildOverviewCard('Canceled Orders', '5'),

              SizedBox(height: 20),
              // Customer Overview
              Text('Customer Overview', style: Theme.of(context).textTheme.titleLarge),
              _buildOverviewCard('New Users', '25'),
              _buildOverviewCard('Active Users', '200'),
              _buildOverviewCard('Total Users', '1,000'),

              SizedBox(height: 20),
              // Vendor List and Sales Record
              Text('Vendor List & Sales Record', style: Theme.of(context).textTheme.titleLarge),
              _buildVendorList(),
              _buildSalesRecord(),

              SizedBox(height: 20),
              // Inventory Progress Chart
              Text('Inventory Progress', style: Theme.of(context).textTheme.titleLarge),
              _buildInventoryProgress(),
            ],
          ),
        ),
      ),
    );
  }

  // Drawer widget (for navigation)
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius:50,
                  child: Icon(Icons.person,size: 50,),
                ),
                Text(
                  'Admin Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.list),
            title: Text('Vendors List'),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context)=>VendorListScreen()));
            },
          ),
          ListTile(
            leading: Icon(Icons.local_activity),
            title: Text('Active Venders'),
            onTap: () {
             Navigator.pushReplacement(context,
                 MaterialPageRoute(builder: (context)=>ActiveVendors()));
            },
          ),
          // ListTile(
          //   leading: Icon(Icons.dashboard),
          //   title: Text('Dashboard'),
          //   onTap: () {
          //     Navigator.pop(context);
          //   },
          // ),
          ListTile(
            leading: Icon(Icons.delete),
            title: Text('Deleted Vendors'),
            onTap: () {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>DeletedVendorListScreen()));
            },
          ),
          ListTile(
            leading: Icon(Icons.notifications_active),
            title: Text('Notification'),
            onTap: () {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>NotificationPage()));
            },
          ),
          ListTile(
            leading: Icon(Icons.inventory),
            title: Text('Vendors Inventory'),
            onTap: () {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>VendorInventoryScreen()));
            },
          ),
          SizedBox(
            height: 90,
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
            },
          ),
        ],
      ),
    );
  }

  // Pie Chart for Sales Overview
  Widget _buildSalesPieChart() {
    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(
            color: Colors.blue.shade900,
            value: 40,
            title: '40%',
            radius: 60,
            titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          PieChartSectionData(
            color: Colors.orange.shade600,
            value: 30,
            title: '30%',
            radius: 50,
            titleStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          PieChartSectionData(
            color: Colors.green.shade600,
            value: 20,
            title: '20%',
            radius: 50,
            titleStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          PieChartSectionData(
            color: Colors.red.shade600,
            value: 10,
            title: '10%',
            radius: 40,
            titleStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // Overview card for showing key metrics
  Widget _buildOverviewCard(String title, String value) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        title: Text(title),
        trailing: Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  // Vendor list with sample data
  Widget _buildVendorList() {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.store, color: Colors.blue),
            title: Text('Vendor A'),
            subtitle: Text('Sales: \$50,000'),
          ),
          ListTile(
            leading: Icon(Icons.store, color: Colors.blue),
            title: Text('Vendor B'),
            subtitle: Text('Sales: \$30,000'),
          ),
          ListTile(
            leading: Icon(Icons.store, color: Colors.blue),
            title: Text('Vendor C'),
            subtitle: Text('Sales: \$20,000'),
          ),
        ],
      ),
    );
  }

  // Sales record widget
  Widget _buildSalesRecord() {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.trending_up, color: Colors.green.shade600),
            title: Text('Daily Sales'),
            trailing: Text('\$5,000'),
          ),
          ListTile(
            leading: Icon(Icons.calendar_today, color: Colors.orange.shade600),
            title: Text('Monthly Sales'),
            trailing: Text('\$120,000'),
          ),
        ],
      ),
    );
  }

  // Inventory progress chart with a progress indicator
  Widget _buildInventoryProgress() {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.inventory, color: Colors.blue),
            title: Text('Product A Inventory'),
            trailing: _buildProgressIndicator(0.7),
          ),
          ListTile(
            leading: Icon(Icons.inventory, color: Colors.blue),
            title: Text('Product B Inventory'),
            trailing: _buildProgressIndicator(0.4),
          ),
        ],
      ),
    );
  }

  // Progress indicator for inventory
  Widget _buildProgressIndicator(double progress) {
    return SizedBox(
      width: 100,
      child: LinearProgressIndicator(
        value: progress,
        backgroundColor: Colors.grey.shade300,
        color: Colors.blue.shade900,
      ),
    );
  }
}

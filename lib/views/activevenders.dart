import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';

class ActiveVendors extends StatefulWidget {
  @override
  _ActiveVendorsState createState() => _ActiveVendorsState();
}

class _ActiveVendorsState extends State<ActiveVendors> {
  List<Map<String, String>> activeVendors = [
    {
      'name': 'Vendor A',
      'email': 'vendora@example.com',
      'status': 'Active',
      'sales': '\$50,000',
      'orders': '5',
    },
    {
      'name': 'Vendor B',
      'email': 'vendorb@example.com',
      'status': 'Active',
      'sales': '\$30,000',
      'orders': '2',
    },
  ];

  List<Map<String, String>> nonActiveVendors = [
    {
      'name': 'Vendor C',
      'email': 'vendorc@example.com',
      'status': 'Deactivated',
      'sales': '\$20,000',
      'orders': '0',
    },
    {
      'name': 'Vendor D',
      'email': 'vendord@example.com',
      'status': 'Pending',
      'sales': '\$10,000',
      'orders': '3',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        leading: IconButton(onPressed: (){

          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DashboardScreen()));
        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Center(child: Text('Vendor Management',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Heading
              Text('Vendor Management', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),

              // Active Vendors Summary
              _buildVendorSummary('Active Vendors', activeVendors.length),

              SizedBox(height: 20),

              // Active Vendor List Section
              Text('Active Vendors', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildVendorListSection(context, activeVendors, isActive: true),

              SizedBox(height: 20),

              // Non-Active Vendors Summary
              _buildVendorSummary('Non-Active Vendors', nonActiveVendors.length),

              SizedBox(height: 20),

              // Non-Active Vendor List Section
              Text('Non-Active Vendors', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildVendorListSection(context, nonActiveVendors, isActive: false),
            ],
          ),
        ),
      ),
    );
  }

  // Section for displaying total number of vendors in each category
  Widget _buildVendorSummary(String title, int count) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              '$count',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
            ),
          ],
        ),
      ),
    );
  }

  // Section for displaying Vendor List (Active or Non-Active)
  Widget _buildVendorListSection(BuildContext context, List<Map<String, String>> vendors, {required bool isActive}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: vendors.map((vendor) => _buildVendorItem(vendor, context, isActive)).toList(),
      ),
    );
  }

  // Widget for individual vendor item
  Widget _buildVendorItem(Map<String, String> vendor, BuildContext context, bool isActive) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.store, color: Colors.blue.shade900),
          title: Text(vendor['name']!),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${vendor['email']} - ${vendor['status']}'),
              Text('Total Sales: ${vendor['sales']}'),
              Text('Pending Orders: ${vendor['orders']}'),
            ],
          ),
          trailing: _buildVendorActionButtons(context, vendor['status']!, isActive),
          onTap: () {
            // Navigate to Vendor Details Page
          },
        ),
        Divider(),
      ],
    );
  }

  // Vendor Action Buttons (Deactivate/Reactivate/Details)
  Widget _buildVendorActionButtons(BuildContext context, String status, bool isActive) {
    if (isActive) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.info, color: Colors.blue),
            onPressed: () {
              // View Vendor Details
            },
          ),
          IconButton(
            icon: Icon(Icons.block, color: Colors.red),
            onPressed: () {
              // Deactivate Vendor
            },
          ),
        ],
      );
    } else {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.restore, color: Colors.green),
            onPressed: () {
              // Reactivate Vendor
            },
          ),
          IconButton(
            icon: Icon(Icons.info, color: Colors.blue),
            onPressed: () {
              // View Vendor Details
            },
          ),
        ],
      );
    }
  }
}
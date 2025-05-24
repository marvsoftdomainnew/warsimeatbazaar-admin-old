import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';

class VendorListScreen extends StatefulWidget {
  @override
  _VendorListScreenState createState() => _VendorListScreenState();
}

class _VendorListScreenState extends State<VendorListScreen> {
  List<Map<String, String>> vendors = [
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
      'status': 'Pending',
      'sales': '\$30,000',
      'orders': '2',
    },
    {
      'name': 'Vendor C',
      'email': 'vendorc@example.com',
      'status': 'Deactivated',
      'sales': '\$20,000',
      'orders': '0',
    },
    // Add more vendors as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){

            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context)=>DashboardScreen()));

        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Center(child: Text('Vendor Management',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue.shade900,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Heading
              Text('Vendor List', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),

              // Total Number of Vendors
              _buildVendorSummary(),

              SizedBox(height: 20),

              // Vendor List Section
              Text('All Vendors', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildVendorListSection(context),
            ],
          ),
        ),
      ),
    );
  }

  // Section for displaying total number of vendors
  Widget _buildVendorSummary() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total Vendors:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              '${vendors.length}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
            ),
          ],
        ),
      ),
    );
  }

  // Section for displaying Vendor List with actions
  Widget _buildVendorListSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: vendors.map((vendor) => _buildVendorItem(vendor, context)).toList(),
      ),
    );
  }

  // Widget for individual vendor item
  Widget _buildVendorItem(Map<String, String> vendor, BuildContext context) {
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
          trailing: _buildVendorActionButtons(context, vendor['status']!),
          onTap: () {
            // Navigate to Vendor Details Page
          },
        ),
        Divider(),
      ],
    );
  }

  // Vendor Action Buttons (Approve/Deactivate/Details)
  Widget _buildVendorActionButtons(BuildContext context, String status) {
    if (status == 'Active') {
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
    } else if (status == 'Pending') {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.check_circle, color: Colors.green),
            onPressed: () {
              // Approve Vendor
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
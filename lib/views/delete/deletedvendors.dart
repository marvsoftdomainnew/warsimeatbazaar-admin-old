import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';



class DeletedVendorListScreen extends StatefulWidget {
  @override
  _DeletedVendorListScreenState createState() => _DeletedVendorListScreenState();
}

class _DeletedVendorListScreenState extends State<DeletedVendorListScreen> {
  // Sample deleted vendors data
  List<Map<String, String>> deletedVendors = [
    {
      'name': 'Vendor X',
      'email': 'vendorx@example.com',
      'deletedDate': '01-09-2023',
    },
    {
      'name': 'Vendor Y',
      'email': 'vendory@example.com',
      'deletedDate': '05-09-2023',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){

          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DashboardScreen()));

        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Center(child: Text('Deleted Vendors',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Heading
              Text('Deleted Vendors', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),

              // Deleted Vendors Summary
              _buildVendorSummary(),

              SizedBox(height: 20),

              // Search and Filter Vendors
              _buildSearchFilterSection(),

              SizedBox(height: 20),

              // Deleted Vendor List Section
              Text('Deleted Vendors List', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildDeletedVendorListSection(context),
            ],
          ),
        ),
      ),
    );
  }

  // Section for displaying total number of deleted vendors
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
              'Total Deleted Vendors:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              '${deletedVendors.length}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
            ),
          ],
        ),
      ),
    );
  }

  // Section for Search and Filter Deleted Vendors
  Widget _buildSearchFilterSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.search, color: Colors.blue),
            title: TextField(
              decoration: InputDecoration(
                hintText: 'Search by Vendor Name or Email',
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Section for displaying Deleted Vendor List with actions (restore, permanently delete)
  Widget _buildDeletedVendorListSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: deletedVendors.map((vendor) => _buildDeletedVendorItem(vendor, context)).toList(),
      ),
    );
  }

  // Widget for individual deleted vendor item
  Widget _buildDeletedVendorItem(Map<String, String> vendor, BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.store, color: Colors.blue),
          title: Text(vendor['name']!),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${vendor['email']}'),
              Text('Deleted on: ${vendor['deletedDate']}'),
            ],
          ),
          trailing: _buildDeletedVendorActionButtons(context),
        ),
        Divider(),
      ],
    );
  }

  // Action Buttons for Deleted Vendors (Restore, Permanently Delete)
  Widget _buildDeletedVendorActionButtons(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(Icons.restore, color: Colors.green),
          onPressed: () {
            // Restore Vendor
          },
        ),
        IconButton(
          icon: Icon(Icons.delete_forever, color: Colors.red),
          onPressed: () {
            // Permanently Delete Vendor
          },
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';



class VendorInventoryScreen extends StatefulWidget {
  @override
  _VendorInventoryScreenState createState() => _VendorInventoryScreenState();
}

class _VendorInventoryScreenState extends State<VendorInventoryScreen> {
  // Sample vendors with inventory data
  List<Map<String, dynamic>> vendors = [
    {
      'name': 'Vendor A',
      'email': 'vendora@example.com',
      'status': 'Active',
      'inventory': 500,
    },
    {
      'name': 'Vendor B',
      'email': 'vendorb@example.com',
      'status': 'Active',
      'inventory': 1200,
    },
    {
      'name': 'Vendor C',
      'email': 'vendorc@example.com',
      'status': 'Pending',
      'inventory': 300,
    },
    {
      'name': 'Vendor D',
      'email': 'vendord@example.com',
      'status': 'Deactivated',
      'inventory': 100,
    },
  ];

  // Sort vendors by inventory (descending by default)
  bool isSortedDescending = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){

          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DashboardScreen()));

        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Center(child: Text('Vendor Inventory Management',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Heading
              Text('Vendors Inventory List', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),

              // Total Vendors Summary
              _buildVendorSummary(),

              SizedBox(height: 20),

              // Sort and Filter Section
              _buildSortFilterSection(),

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

  // Section for displaying total vendors and top vendor by inventory
  Widget _buildVendorSummary() {
    // Find the vendor with the most items
    var topVendor = vendors.reduce((a, b) => a['inventory'] > b['inventory'] ? a : b);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total Vendors: ${vendors.length}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Top Vendor by Inventory: ${topVendor['name']} (${topVendor['inventory']} items)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
            ),
          ],
        ),
      ),
    );
  }

  // Sort and Filter Section
  Widget _buildSortFilterSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.filter_list, color: Colors.blue),
            title: Text('Sort by Inventory'),
            trailing: DropdownButton<bool>(
              value: isSortedDescending,
              items: [
                DropdownMenuItem(
                  value: true,
                  child: Text('Most to Least'),
                ),
                DropdownMenuItem(
                  value: false,
                  child: Text('Least to Most'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  isSortedDescending = value!;
                  vendors.sort((a, b) => isSortedDescending
                      ? b['inventory'].compareTo(a['inventory'])
                      : a['inventory'].compareTo(b['inventory']));
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  // Section for displaying Vendor List with inventory data
  Widget _buildVendorListSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: vendors.map((vendor) => _buildVendorItem(vendor, context)).toList(),
      ),
    );
  }

  // Widget for individual vendor item with inventory
  Widget _buildVendorItem(Map<String, dynamic> vendor, BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.store, color: Colors.blue.shade900),
          title: Text(vendor['name']!),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${vendor['email']} - ${vendor['status']}'),
              Text('Inventory: ${vendor['inventory']} items'),
            ],
          ),
          trailing: _buildVendorActionButtons(context, vendor['status']!),
          onTap: () {
            // Navigate to Vendor Inventory Details Page
          },
        ),
        Divider(),
      ],
    );
  }

  // Vendor Action Buttons (Manage Inventory/Details)
  Widget _buildVendorActionButtons(BuildContext context, String status) {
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
          icon: Icon(Icons.inventory, color: Colors.green),
          onPressed: () {
            // Manage Vendor Inventory
          },
        ),
      ],
    );
  }
}

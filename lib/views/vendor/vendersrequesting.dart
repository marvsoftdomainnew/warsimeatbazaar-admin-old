

import 'package:flutter/material.dart';

class VendorRequestListScreen extends StatefulWidget {
  @override
  _VendorRequestListScreenState createState() =>
      _VendorRequestListScreenState();
}

class _VendorRequestListScreenState extends State<VendorRequestListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Vendor Requests',
          style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.red[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchBar(),
            SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  VendorRequestCard(
                      vendorName: "FreshMeat Supplies",
                      vendorCategory: "Goat, Chicken",
                      vendorContact: "+123 456 7890",
                      imageUrl:
                      "https://via.placeholder.com/150"), // Sample vendor
                  VendorRequestCard(
                      vendorName: "Green Farms",
                      vendorCategory: "Organic Meat",
                      vendorContact: "+123 456 7891",
                      imageUrl:
                      "https://via.placeholder.com/150"), // Sample vendor
                  VendorRequestCard(
                      vendorName: "Local Meat Vendors",
                      vendorCategory: "Lamb, Goat",
                      vendorContact: "+123 456 7892",
                      imageUrl:
                      "https://via.placeholder.com/150"), // Sample vendor
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Search Bar Widget
class SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search Vendor Requests...',
          border: InputBorder.none,
          icon: Icon(Icons.search),
        ),
      ),
    );
  }
}

// Vendor Request Card Widget
class VendorRequestCard extends StatelessWidget {
  final String vendorName;
  final String vendorCategory;
  final String vendorContact;
  final String imageUrl;

  VendorRequestCard(
      {required this.vendorName,
        required this.vendorCategory,
        required this.vendorContact,
        required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(imageUrl),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vendorName,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  SizedBox(height: 5),
                  Text(
                    vendorCategory,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    vendorContact,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.check_circle, color: Colors.green),
                  onPressed: () {
                    _showConfirmationDialog(
                        context, "Accept", "Are you sure you want to accept this vendor?", true);
                  },
                ),
                IconButton(
                  icon: Icon(Icons.cancel, color: Colors.red),
                  onPressed: () {
                    _showConfirmationDialog(
                        context, "Reject", "Are you sure you want to reject this vendor?", false);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Confirmation Dialog for Accept or Reject
void _showConfirmationDialog(BuildContext context, String action, String message, bool isAccept) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('$action Vendor'),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            child: Text('Cancel'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: Text(action),
            onPressed: () {
              // Handle the action (accept or reject)
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
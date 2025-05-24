import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';



class VendorListScreen extends StatefulWidget {
  @override
  _VendorListScreenState createState() => _VendorListScreenState();
}

class _VendorListScreenState extends State<VendorListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DashboardScreen()));
        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Center(child: Text('Vendors List',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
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
                  VendorCard(
                      vendorName: "Washingo",
                      vendorCategory: "Delux",
                      vendorContact: "+123 456 7890",
                      imageUrl:
                      "https://www.autoflege.com/uploads/Deeplinkimage/711386442.png"), // Sample vendor
                  VendorCard(
                      vendorName: "Green Supplier",
                      vendorCategory: "Normal",
                      vendorContact: "+123 456 7891",
                      imageUrl:
                      "https://5.imimg.com/data5/BW/MP/VN/SELLER-63992132/car-washing-500x500.jpg"), // Sample vendor
                  VendorCard(
                      vendorName: "All in One",
                      vendorCategory: "Service and Washing",
                      vendorContact: "+123 456 7892",
                      imageUrl:
                      "https://5.imimg.com/data5/GT/IS/MY-9867285/automatic-car-wash-500x500.jpg"), // Sample vendor
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add vendor action
        },
        child: Icon(Icons.add,color: Colors.white,),
        backgroundColor: Colors.blue,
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
          hintText: 'Search Vendors...',
          border: InputBorder.none,
          icon: Icon(Icons.search),
        ),
      ),
    );
  }
}

// Vendor Card Widget
class VendorCard extends StatelessWidget {
  final String vendorName;
  final String vendorCategory;
  final String vendorContact;
  final String imageUrl;

  VendorCard(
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
            IconButton(
              icon: Icon(Icons.edit, color: Colors.blue),
              onPressed: () {
                // Edit vendor action
              },
            ),
            IconButton(
              icon: Icon(Icons.delete, color: Colors.blue),
              onPressed: () {
                // Delete vendor action
              },
            ),
          ],
        ),
      ),
    );
  }
}
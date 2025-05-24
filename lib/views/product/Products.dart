



import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';

class ProductListScreen extends StatefulWidget {
  @override
  _ProductListScreenState createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DashboardScreen()));
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),
        title: Text('Product Listings'),
        backgroundColor: Colors.red[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            SearchBar(),
            SizedBox(height: 20),
            // Product List
            Expanded(
              child: ListView(
                children: [
                  ProductCard(
                    productName: "Premium Beef",
                    productPrice: "\$20/kg",
                    productCategory: "Meat",
                    productStock: "In Stock",
                    imageUrl: "https://via.placeholder.com/150",
                  ),
                  ProductCard(
                    productName: "Organic Chicken",
                    productPrice: "\$15/kg",
                    productCategory: "Poultry",
                    productStock: "Low Stock",
                    imageUrl: "https://via.placeholder.com/150",
                  ),
                  ProductCard(
                    productName: "Lamb Chops",
                    productPrice: "\$25/kg",
                    productCategory: "Meat",
                    productStock: "In Stock",
                    imageUrl: "https://via.placeholder.com/150",
                  ),
                  ProductCard(
                    productName: "Fresh Fish",
                    productPrice: "\$12/kg",
                    productCategory: "Seafood",
                    productStock: "Out of Stock",
                    imageUrl: "https://via.placeholder.com/150",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action to add new product
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.red[800],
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
          hintText: 'Search Products...',
          border: InputBorder.none,
          icon: Icon(Icons.search),
        ),
      ),
    );
  }
}

// Product Card Widget
class ProductCard extends StatelessWidget {
  final String productName;
  final String productPrice;
  final String productCategory;
  final String productStock;
  final String imageUrl;

  ProductCard({
    required this.productName,
    required this.productPrice,
    required this.productCategory,
    required this.productStock,
    required this.imageUrl,
  });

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
            // Product Image
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(imageUrl),
            ),
            SizedBox(width: 16),
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  SizedBox(height: 5),
                  Text(
                    productCategory,
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 5),
                  Text(
                    productPrice,
                    style: TextStyle(fontSize: 16, color: Colors.red[800]),
                  ),
                  SizedBox(height: 5),
                  Text(
                    productStock,
                    style: TextStyle(
                      fontSize: 16,
                      color: productStock == "In Stock"
                          ? Colors.green
                          : productStock == "Low Stock"
                          ? Colors.orange
                          : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            // Action Buttons
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.blue),
                  onPressed: () {
                    // Edit product action
                  },
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    // Delete product action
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
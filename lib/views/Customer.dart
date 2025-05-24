import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';


class OrderListScreen extends StatefulWidget {
  @override
  _OrderListScreenState createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DashboardScreen()));
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),
        title: Center(child: Text('Orders',style: TextStyle(color: Colors.white),)),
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
            // Order List
            Expanded(
              child: ListView(
                children: [

                  OrderCard(
                    orderNumber: "#12345",
                    customerName: "John Doe",
                    productDetails: "3x Premium Beef, 2x Chicken Breast",
                    totalPrice: "\$150",
                    orderStatus: "Pending",
                    orderDate: "Oct 17, 2024",
                  ),

                  OrderCard(
                    orderNumber: "#12346",
                    customerName: "Jane Smith",
                    productDetails: "5x Fresh Lamb",
                    totalPrice: "\$200",
                    orderStatus: "Shipped",
                    orderDate: "Oct 16, 2024",
                  ),

                  OrderCard(
                    orderNumber: "#12347",
                    customerName: "Bob Williams",
                    productDetails: "2x Fish Fillet, 3x Chicken Legs",
                    totalPrice: "\$120",
                    orderStatus: "Delivered",
                    orderDate: "Oct 15, 2024",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action to add a new order or other order management actions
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
          hintText: 'Search Orders...',
          border: InputBorder.none,
          icon: Icon(Icons.search),
        ),
      ),
    );
  }
}

// Order Card Widget
class OrderCard extends StatelessWidget {
  final String orderNumber;
  final String customerName;
  final String productDetails;
  final String totalPrice;
  final String orderStatus;
  final String orderDate;

  OrderCard({
    required this.orderNumber,
    required this.customerName,
    required this.productDetails,
    required this.totalPrice,
    required this.orderStatus,
    required this.orderDate,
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
            // Order Number and Date
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    orderNumber,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Customer: $customerName",
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 5),
                  Text(
                    productDetails,
                    style: TextStyle(fontSize: 16, color: Colors.grey[800]),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Total: $totalPrice",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red[800]),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Order Date: $orderDate",
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            // Order Status and Action Buttons
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    orderStatus,
                    style: TextStyle(
                      fontSize: 16,
                      color: orderStatus == "Pending"
                          ? Colors.orange
                          : orderStatus == "Shipped"
                          ? Colors.blue
                          : Colors.green,
                    ),
                  ),

                  SizedBox(height: 5),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: Icon(Icons.local_shipping, color: Colors.blue),
                        onPressed: () {
                          // Mark as shipped
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.cancel, color: Colors.red),
                        onPressed: () {
                          // Cancel the order
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

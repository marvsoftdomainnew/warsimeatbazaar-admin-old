import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';


class DeleteProductPage extends StatelessWidget {
  void _deleteProduct(BuildContext context, String productId) {
    // API call to delete product
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Product Deleted Successfully for $productId')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue,
          leading: IconButton(onPressed: (){
            Navigator.pushReplacement(context,
                MaterialPageRoute(
                    builder: (context) =>DashboardScreen() ));
          }, icon: Icon(Icons.arrow_back,color: Colors.white,)),          title: Center(child: Text('Delete Product',style: TextStyle(color: Colors.white),))),
      body: ListView.builder(
        itemCount: 5, // Replace with product list count
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Product ${index + 1}'),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                _deleteProduct(context, 'product-id-$index'); // Pass context and product ID
              },
            ),
          );
        },
      ),
    );
  }
}

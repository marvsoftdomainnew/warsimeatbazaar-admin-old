import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/product_management_screen.dart';


class ViewProductCategoriesPage extends StatefulWidget {
  @override
  _ViewProductCategoriesPageState createState() =>
      _ViewProductCategoriesPageState();
}

class _ViewProductCategoriesPageState extends State<ViewProductCategoriesPage> {
  // Example list of categories (to be replaced with actual data from the backend)
  // dj jkfdhjbhjg nidgkjfhb
  List<Map<String, dynamic>> categories = [
    {
      'id': 1,
      'name': 'Car Shampoo',
      'description': 'High-quality shampoos for car washing.',
    },
    {
      'id': 2,
      'name': 'Car Wax',
      'description': 'Premium car wax for polishing and protection.',
    },
    {
      'id': 3,
      'name': 'Wheel Cleaners',
      'description': 'Effective cleaners for tires and rims.',
    },
    {
      'id': 4,
      'name': 'Microfiber Cloths',
      'description': 'Soft and absorbent microfiber cloths.',
    },
  ];

  void _editCategory(int id) {
    // Logic to edit a category (navigate to an edit page or show a dialog)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit category with ID $id')),
    );
  }

  void _deleteCategory(int id) {
    // Show confirmation dialog before deleting
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Category'),
        content: Text('Are you sure you want to delete this category?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Close dialog
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                categories.removeWhere((category) => category['id'] == id);
              });
              Navigator.pop(context); // Close dialog
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Category deleted successfully')),
              );
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // void _addCategory() {
  //   // Logic to add a new category (navigate to an add page or show a dialog)
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(content: Text('Add new category')),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>ProductManagementScreen()));

        }, icon:Icon(Icons.arrow_back,color: Colors.white,)),
        title: Center(
          child: Text(
            'View Product Categories',
            style: TextStyle(color: Colors.white),
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Add Category Button
            // ElevatedButton(
            //   // onPressed: _addCategory,
            //   onPressed: (){},
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.blue,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(10),
            //     ),
            //   ),
            //   child: Row(
            //     mainAxisSize: MainAxisSize.min,
            //     children: [
            //       Icon(Icons.add, color: Colors.white),
            //       SizedBox(width: 8),
            //       Text('Add Category', style: TextStyle(color: Colors.white)),
            //     ],
            //   ),
            // ),
            SizedBox(height: 20),

            // Categories List
            Expanded(
              child: ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.shade100,
                        child: Text(
                          category['name'][0], // First letter of the category name
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                      title: Text(category['name']),
                      subtitle: Text(category['description']),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => _editCategory(category['id']),
                            icon: Icon(Icons.edit, color: Colors.orange),
                          ),
                          IconButton(
                            onPressed: () => _deleteCategory(category['id']),
                            icon: Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                      onTap: () {
                        // Navigate to category details page
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                'Viewing details for ${category['name']}'),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

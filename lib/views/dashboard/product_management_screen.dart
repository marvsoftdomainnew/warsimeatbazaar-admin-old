import 'package:flutter/material.dart';
import 'package:warsi_admin/views/product/addnewproduct.dart';
import 'package:warsi_admin/views/product/addproduct.dart';
import 'package:warsi_admin/views/vendor/approveandreviews.dart';
import 'package:warsi_admin/views/delete/deletepage.dart';
import 'package:warsi_admin/views/editcategory.dart';
import 'package:warsi_admin/views/editpage.dart';
import 'package:warsi_admin/views/reviewsandrating.dart';
import 'package:warsi_admin/views/varientpage.dart';
import 'package:warsi_admin/views/vendor/vendorsinventory.dart';
import 'package:warsi_admin/views/viewproductcategoriespage.dart';



class ProductManagementScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Product Management',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Heading
              Text('Manage Products', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              // Add/Edit/Delete Products
              _buildProductManagementSection(context),

              SizedBox(height: 20),
              // Product Categories
              Text('Product Categories', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildCategoryManagementSection(context),

              SizedBox(height: 20),
              // Product Variants
              Text('Product Variants', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildProductVariantsSection(context),

              SizedBox(height: 20),
              // Inventory Management
              Text('Inventory Management', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildInventoryManagementSection(context),

              SizedBox(height: 20),
              // Product Reviews & Ratings
              Text('Product Reviews & Ratings', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildReviewsSection(context),

              SizedBox(height: 20),
              // Bulk Import/Export Products
              Text('Bulk Import/Export Products', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildBulkImportExportSection(),
            ],
          ),
        ),
      ),
    );
  }

  // Section for Adding/Editing/Deleting Products
  Widget _buildProductManagementSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.add_circle_outline, color: Colors.green),
            title: Text('Add New Product'),
            onTap: () {
Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>AddProductPage()));
              // Navigate to Add Product Screen
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.edit, color: Colors.blue),
            title: Text('Edit Existing Product'),
            onTap: () {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>EditProductPage()));
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.delete_outline, color: Colors.blue),
            title: Text('Delete Product'),
            onTap: () {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>DeleteProductPage()));
            },
          ),
        ],
      ),
    );
  }

  // Section for Managing Product Categories
  Widget _buildCategoryManagementSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.category, color: Colors.orange),
            title: Text('View Categories'),
            onTap: () {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>ViewProductCategoriesPage()));
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.add_circle_outline, color: Colors.green),
            title: Text('Add New Category'),
            onTap: () {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>AddNewCategoryPage()));

            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.edit, color: Colors.blue),
            title: Text('Edit Category'),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => EditCategory()));
            }),
        ],
      ),
    );
  }

  // Section for Product Variants Management
  Widget _buildProductVariantsSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.view_list, color: Colors.blue),
            title: Text('Manage Variants (Size, Color, etc.)'),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => ProductVariantsPage()));            },
          ),
        ],
      ),
    );
  }

  // Section for Inventory Management
  Widget _buildInventoryManagementSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.inventory, color: Colors.blue.shade900),
            title: Text('View Inventory'),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(
                      builder: (context) => VendorInventoryScreen()));
            }),
          // Divider(),
          // ListTile(
          //   leading: Icon(Icons.warning, color: Colors.blue),
          //   title: Text('Low Stock Alerts'),
          //   onTap: () {
          //     // Navigate to Low Stock Alerts Screen
          //   },
          // ),
        ],
      ),
    );
  }

  // Section for Product Reviews & Ratings
  Widget _buildReviewsSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.rate_review, color: Colors.orange),
            title: Text('View Reviews & Ratings'),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(
                      builder: (context) =>ReviewsAndRatingsPage()));
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.check, color: Colors.green),
            title: Text('Approve Reviews'),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => ApproveReviewsPage()));            },
          ),
        ],
      ),
    );
  }

  // Section for Bulk Import/Export of Products
  Widget _buildBulkImportExportSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.import_export, color: Colors.purple),
            title: Text('Import Products (CSV/Excel)'),
            onTap: () {
              // Navigate to Import Products Screen
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.download, color: Colors.green),
            title: Text('Export Products (CSV/Excel)'),
            onTap: () {
              // Navigate to Export Products Screen
            },
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class UserManagementScreen extends StatefulWidget {
  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('User Management',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Heading
              Text('Manage Users', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),

              // Search and Filter Section
              _buildSearchFilterSection(),

              SizedBox(height: 20),

              // User List Section
              Text('User List', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildUserListSection(context),

              SizedBox(height: 20),

              // Blocked Users Section
              Text('Blocked Users', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildBlockedUsersSection(),

              SizedBox(height: 20),

              // User Activity Logs Section
              Text('User Activity Logs', style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              _buildUserActivityLogsSection(),
            ],
          ),
        ),
      ),
    );
  }

  // Section for Search and Filter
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
                hintText: 'Search by Name or Email',
                border: InputBorder.none,
              ),
            ),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.filter_list, color: Colors.blue),
            title: Text('Filter by Role'),
            trailing: DropdownButton<String>(
              items: [
                DropdownMenuItem(value: 'All', child: Text('All')),
                DropdownMenuItem(value: 'Customer', child: Text('Customer')),
                DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                DropdownMenuItem(value: 'Vendor', child: Text('Vendor')),
              ],
              onChanged: (value) {
                // Handle Filter Change
              },
              hint: Text('Select Role'),
            ),
          ),
        ],
      ),
    );
  }

  // Section for displaying User List with actions (edit, delete, block)
  Widget _buildUserListSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.person, color: Colors.blue.shade900),
            title: Text('John Doe'),
            subtitle: Text('johndoe@example.com - Customer'),
            trailing: _buildActionButtons(context),
            onTap: () {
              // Navigate to Edit User Page
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.person, color: Colors.blue.shade900),
            title: Text('Jane Smith'),
            subtitle: Text('janesmith@example.com - Vendor'),
            trailing: _buildActionButtons(context),
            onTap: () {
              // Navigate to Edit User Page
            },
          ),
        ],
      ),
    );
  }

  // Action buttons for user (edit, block, delete)
  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(Icons.edit, color: Colors.green),
          onPressed: () {
            // Navigate to Edit User Screen
          },
        ),
        IconButton(
          icon: Icon(Icons.block, color: Colors.blue),
          onPressed: () {
            // Block User
          },
        ),
        IconButton(
          icon: Icon(Icons.delete, color: Colors.blue),
          onPressed: () {
            // Delete User
          },
        ),
      ],
    );
  }

  // Section for displaying Blocked Users
  Widget _buildBlockedUsersSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.block, color: Colors.blue),
            title: Text('David Brown'),
            subtitle: Text('davidbrown@example.com - Blocked'),
            trailing: ElevatedButton(
              onPressed: () {
                // Unblock User
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text('Unblock', style: TextStyle(color: Colors.white)),
            ),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.block, color: Colors.blue),
            title: Text('Lucy Johnson'),
            subtitle: Text('lucyjohnson@example.com - Blocked'),
            trailing: ElevatedButton(
              onPressed: () {
                // Unblock User
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text('Unblock', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  // Section for displaying User Activity Logs
  Widget _buildUserActivityLogsSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.history, color: Colors.orange),
            title: Text('John Doe'),
            subtitle: Text('Logged in at 10:30 AM - 25th Dec'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.history, color: Colors.orange),
            title: Text('Jane Smith'),
            subtitle: Text('Updated Profile at 2:00 PM - 24th Dec'),
          ),
        ],
      ),
    );
  }
}

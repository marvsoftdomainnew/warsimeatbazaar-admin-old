import 'package:flutter/material.dart';

class OrderManagementScreen extends StatefulWidget {
  const OrderManagementScreen({super.key});

  @override
  State<OrderManagementScreen> createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends State<OrderManagementScreen> {
  final List<Map<String, dynamic>> orders = [
    {
      'id': '#12345',
      'customer': 'John Doe',
      'amount': 150.00,
      'status': 'Pending',
    },
    {
      'id': '#12346',
      'customer': 'Jane Smith',
      'amount': 200.00,
      'status': 'Pending',
    },
    {
      'id': '#12341',
      'customer': 'Michael Johnson',
      'amount': 300.00,
      'status': 'Completed',
    },
    {
      'id': '#12342',
      'customer': 'Emily Davis',
      'amount': 400.00,
      'status': 'Completed',
    },
    {
      'id': '#12339',
      'customer': 'David Brown',
      'amount': 100.00,
      'status': 'Return Requested',
    },
    {
      'id': '#12340',
      'customer': 'Lucy White',
      'amount': 120.00,
      'status': 'Return Requested',
    },
  ];

  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text('Order Management', style: TextStyle(color: Colors.white)),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Analytics Section
            Text('Order Analytics', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 10),
            _buildOrderAnalyticsSection(),

            SizedBox(height: 20),

            // Filter Section
            _buildFilterSection(),

            SizedBox(height: 20),

            // Order List Section
            Expanded(
              child: _buildOrderList(),
            ),
          ],
        ),
      ),
    );
  }

  // Order Analytics Section
  Widget _buildOrderAnalyticsSection() {
    final totalOrders = orders.length;
    final pendingOrders = orders.where((order) => order['status'] == 'Pending').length;
    final completedOrders = orders.where((order) => order['status'] == 'Completed').length;
    final returns = orders.where((order) => order['status'] == 'Return Requested').length;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildAnalyticsCard('Total', totalOrders.toString()),
            _buildAnalyticsCard('Pending', pendingOrders.toString()),
            _buildAnalyticsCard('Completed', completedOrders.toString()),
            _buildAnalyticsCard('Returns', returns.toString()),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticsCard(String title, String value) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(title, style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  // Filter Section
  Widget _buildFilterSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Orders', style: Theme.of(context).textTheme.titleLarge),
        DropdownButton<String>(
          value: selectedFilter,
          items: [
            DropdownMenuItem(value: 'All', child: Text('All')),
            DropdownMenuItem(value: 'Pending', child: Text('Pending')),
            DropdownMenuItem(value: 'Completed', child: Text('Completed')),
            DropdownMenuItem(value: 'Return Requested', child: Text('Returns')),
          ],
          onChanged: (value) {
            setState(() {
              selectedFilter = value!;
            });
          },
        ),
      ],
    );
  }

  // Order List Section
  Widget _buildOrderList() {
    final filteredOrders = selectedFilter == 'All'
        ? orders
        : orders.where((order) => order['status'] == selectedFilter).toList();

    if (filteredOrders.isEmpty) {
      return Center(
        child: Text('No orders found for the selected filter'),
      );
    }

    return ListView.builder(
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];
        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Icon(
              _getStatusIcon(order['status']),
              color: _getStatusColor(order['status']),
            ),
            title: Text('${order['id']} - ${order['customer']}'),
            subtitle: Text('\$${order['amount'].toStringAsFixed(2)}'),
            trailing: _buildOrderAction(order['status']),
            onTap: () {
              // Navigate to Order Details Page
            },
          ),
        );
      },
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'Pending':
        return Icons.pending;
      case 'Completed':
        return Icons.check_circle;
      case 'Return Requested':
        return Icons.keyboard_return;
      default:
        return Icons.info;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return Colors.orange;
      case 'Completed':
        return Colors.green;
      case 'Return Requested':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  Widget _buildOrderAction(String status) {
    if (status == 'Pending') {
      return ElevatedButton(
        onPressed: () {
          // Handle Mark as Shipped
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text('Mark as Shipped', style: TextStyle(color: Colors.white)),
      );
    } else if (status == 'Return Requested') {
      return ElevatedButton(
        onPressed: () {

          // Handle Approve Refund

        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text('Approve Refund', style: TextStyle(color: Colors.white)),
      );
    }

    return SizedBox.shrink();
  }
}

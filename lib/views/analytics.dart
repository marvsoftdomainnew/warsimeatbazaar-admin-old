import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';

class AnalyticsPage extends StatefulWidget {
  @override
  _AnalyticsPageState createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        leading: IconButton(onPressed: ()

        {
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context)=>DashboardScreen()));
        },
            icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),

        title: Center(child: Text('Analytics Dashboard',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.red[800],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time Filter Dropdown
            TimeFilterDropdown(),
            SizedBox(height: 20),
            // Sales Overview Chart
            Text(
              "Sales Overview",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            SalesLineChart(),
            SizedBox(height: 20),
            // Revenue by Product Section
            Text(
              "Top-Selling Products",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            RevenueByProductBarChart(),
            SizedBox(height: 20),
            // Customer Activity Pie Chart
            Text(
              "Customer Activity",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            CustomerActivityPieChart(),
            SizedBox(height: 20),
            // Order Statistics
            Text(
              "Order Statistics",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            OrderStatisticsCard(),
          ],
        ),
      ),
    );
  }
}

// Dropdown for Time Filters (Last 7 Days, Last 30 Days, etc.)
class TimeFilterDropdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      items: <String>['Last 7 Days', 'Last 30 Days', 'Last 90 Days', 'All Time']
          .map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (_) {},
      hint: Text('Select Time Period'),
      isExpanded: true,
    );
  }
}

// Sales Line Chart
class SalesLineChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.grey[400]!, blurRadius: 10)],
      ),
      child: LineChart(
        LineChartData(
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: [
                FlSpot(0, 100),
                FlSpot(1, 200),
                FlSpot(2, 150),
                FlSpot(3, 250),
                FlSpot(4, 300),
                FlSpot(5, 450),
                FlSpot(6, 400),
              ],
              isCurved: true,
              color: Colors.red[800],
              barWidth: 4,
              isStrokeCapRound: true,
              belowBarData: BarAreaData(show: false),
            ),
          ],
        ),
      ),
    );
  }
}

// Revenue by Product Bar Chart
class RevenueByProductBarChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.grey[400]!, blurRadius: 10)],
      ),
      child: BarChart(
        BarChartData(
          borderData: FlBorderData(show: false),
          barGroups: [
            BarChartGroupData(x: 0, barRods: [
              BarChartRodData(fromY: 100, color: Colors.blue, toY:100 ),
            ]),
            BarChartGroupData(x: 1, barRods: [
              BarChartRodData(fromY: 200, color: Colors.green, toY: 100),
            ]),
            BarChartGroupData(x: 2, barRods: [
              BarChartRodData(fromY: 150, color: Colors.orange, toY: 100),
            ]),
            BarChartGroupData(x: 3, barRods: [
              BarChartRodData(fromY: 250, color: Colors.red, toY: 100),
            ]),
          ],
        ),
      ),
    );
  }
}

// Customer Activity Pie Chart
class CustomerActivityPieChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.grey[400]!, blurRadius: 10)],
      ),
      child: PieChart(
        PieChartData(
          sections: [
            PieChartSectionData(
              color: Colors.green,
              value: 60,
              title: '60%',
              radius: 50,
              titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            PieChartSectionData(
              color: Colors.red,
              value: 40,
              title: '40%',
              radius: 50,
              titleStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// Order Statistics Card
class OrderStatisticsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.grey[400]!, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              OrderStatTile(
                title: 'Total Orders',
                value: '340',
                icon: Icons.shopping_cart,
                color: Colors.red,
              ),
              OrderStatTile(
                title: 'Avg Order Value',
                value: '\$150',
                icon: Icons.attach_money,
                color: Colors.green,
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              OrderStatTile(
                title: 'Pending Orders',
                value: '50',
                icon: Icons.timelapse,
                color: Colors.orange,
              ),
              OrderStatTile(
                title: 'Completed Orders',
                value: '290',
                icon: Icons.check_circle,
                color: Colors.blue,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Individual Order Statistic Tile
class OrderStatTile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  OrderStatTile(
      {required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 40),
        SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          title,
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
      ],
    );
  }
}
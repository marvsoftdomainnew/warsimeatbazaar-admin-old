import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';


class ReviewsAndRatingsPage extends StatefulWidget {
  @override
  _ReviewsAndRatingsPageState createState() => _ReviewsAndRatingsPageState();
}

class _ReviewsAndRatingsPageState extends State<ReviewsAndRatingsPage> {
  // Example list of reviews (replace with data from the backend)
  final List<Map<String, dynamic>> reviews = [
    {
      'customer': 'John Doe',
      'rating': 5,
      'review': 'Excellent service! My car looks brand new.',
      'date': '2024-11-15',
    },
    {
      'customer': 'Jane Smith',
      'rating': 4,
      'review': 'Great job overall, but there was a slight delay.',
      'date': '2024-11-14',
    },
    {
      'customer': 'Michael Johnson',
      'rating': 3,
      'review': 'Service was okay, but not up to expectations.',
      'date': '2024-11-13',
    },
    {
      'customer': 'Emily Davis',
      'rating': 5,
      'review': 'Amazing service! Highly recommended.',
      'date': '2024-11-12',
    },
  ];

  void _respondToReview(String customer) {
    // Logic to respond to a review (e.g., show a dialog)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Responding to review by $customer')),
    );
  }

  void _deleteReview(String customer) {
    // Show confirmation dialog before deleting a review
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Review'),
        content: Text('Are you sure you want to delete this review?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Close dialog
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                reviews.removeWhere((review) => review['customer'] == customer);
              });
              Navigator.pop(context); // Close dialog
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Review deleted successfully')),
              );
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
      Navigator.pushReplacement(context,
          MaterialPageRoute(
              builder: (context) =>DashboardScreen() ));
    }, icon: Icon(Icons.arrow_back,color: Colors.white,)),

        title: Center(
          child: Text(
            'Reviews and Ratings',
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
            Text(
              'Customer Reviews',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 10),
            Expanded(
              child: reviews.isNotEmpty
                  ? ListView.builder(
                itemCount: reviews.length,
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.shade100,
                        child: Text(
                          review['customer'][0], // First letter of customer name
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(review['customer']),
                          Row(
                            children: List.generate(
                              review['rating'],
                                  (i) => Icon(Icons.star, color: Colors.yellow, size: 16),
                            ),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 4),
                          Text(review['review']),
                          SizedBox(height: 8),
                          Text(
                            review['date'],
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'Respond') {
                            _respondToReview(review['customer']);
                          } else if (value == 'Delete') {
                            _deleteReview(review['customer']);
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'Respond',
                            child: Text('Respond'),
                          ),
                          PopupMenuItem(
                            value: 'Delete',
                            child: Text('Delete'),
                          ),
                        ],
                        icon: Icon(Icons.more_vert),
                      ),
                    ),
                  );
                },
              )
                  : Center(
                child: Text('No reviews available'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

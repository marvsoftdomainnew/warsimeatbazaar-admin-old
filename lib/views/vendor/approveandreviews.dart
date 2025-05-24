import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';

class ApproveReviewsPage extends StatefulWidget {
  @override
  _ApproveReviewsPageState createState() => _ApproveReviewsPageState();
}

class _ApproveReviewsPageState extends State<ApproveReviewsPage> {
  final List<Map<String, dynamic>> reviews = [
    {
      "user": "John Doe",
      "review": "Great product! Loved it.",
      "rating": 4,
      "date": "Nov 10, 2024",
    },
    {
      "user": "Jane Smith",
      "review": "Good quality but delivery was delayed.",
      "rating": 3,
      "date": "Nov 12, 2024",
    },
    {
      "user": "Alex Johnson",
      "review": "Not satisfied. Product was defective.",
      "rating": 1,
      "date": "Nov 14, 2024",
    },
  ];

  void approveReview(int index) {
    setState(() {
      reviews.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Review approved successfully!")),
    );
  }

  void rejectReview(int index) {
    setState(() {
      reviews.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Review rejected successfully!")),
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
        title: Center(child: Text("Approve Reviews",style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: reviews.isEmpty
            ? Center(
          child: Text(
            "No reviews to approve.",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        )
            : ListView.builder(
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            final review = reviews[index];
            return Card(
              margin: EdgeInsets.only(bottom: 16),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          review['user'],
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          review['date'],
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: List.generate(
                        5,
                            (star) => Icon(
                          star < review['rating']
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                          size: 20,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      review['review'],
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => rejectReview(index),
                          child: Text(
                            "Reject",
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () => approveReview(index),
                          child: Text("Approve",style: TextStyle(color: Colors.white),),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

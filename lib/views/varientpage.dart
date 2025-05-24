import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';


class ProductVariantsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushReplacement(context,
              MaterialPageRoute(
                  builder: (context) =>DashboardScreen() ));
        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Center(child: Text('Product Variants',style: TextStyle(color: Colors.white),)),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Choose Variants",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  VariantCard(
                    title: "Size",
                    options: ["S", "M", "L", "XL", "XXL"],
                  ),
                  VariantCard(
                    title: "Color",
                    options: ["Red", "Blue", "Green", "Black", "White"],
                    isColorOption: true,
                  ),
                  VariantCard(
                    title: "Material",
                    options: ["Cotton", "Polyester", "Silk"],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            // Add your onPressed logic here
          },
          child: Text("Add",style: TextStyle(color: Colors.white),),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            padding: EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }
}

class VariantCard extends StatefulWidget {
  final String title;
  final List<String> options;
  final bool isColorOption;

  VariantCard({
    required this.title,
    required this.options,
    this.isColorOption = false,
  });

  @override
  _VariantCardState createState() => _VariantCardState();
}

class _VariantCardState extends State<VariantCard> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            widget.isColorOption
                ? Row(
              children: widget.options.map((option) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedOption = option;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: _getColor(option),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selectedOption == option
                            ? Colors.deepOrangeAccent
                            : Colors.grey.shade300,
                        width: 3,
                      ),
                    ),
                    width: 40,
                    height: 40,
                  ),
                );
              }).toList(),
            )
                : Wrap(
              spacing: 8,
              children: widget.options.map((option) {
                return ChoiceChip(
                  label: Text(option),
                  selected: selectedOption == option,
                  onSelected: (isSelected) {
                    setState(() {
                      selectedOption = isSelected ? option : null;
                    });
                  },
                  selectedColor: Colors.deepOrangeAccent.withOpacity(0.8),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to map color names to actual colors
  Color _getColor(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      default:
        return Colors.grey;
    }
  }
}

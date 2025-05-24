import 'package:flutter/material.dart';
import 'package:warsi_admin/views/dashboard/dashboard_screen.dart';



class EditProfilePage extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed:(){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DashboardScreen()));} , icon: Icon(Icons.arrow_back,color: Colors.white,)),

        backgroundColor: Colors.blue,
        elevation: 0,
        title: Text(
          'Edit Profile',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: 110,
                    backgroundColor: Colors.transparent,
                    backgroundImage: AssetImage('assets/waingo.png',), // Replace with your profile picture asset
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: IconButton(
                      icon: Icon(Icons.camera_alt, color: Colors.white),
                      color: Colors.teal,
                      onPressed: () {
                        // Implement your profile picture change functionality
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              buildTextField("Full Name", "wasin goo"),
              SizedBox(height: 20),
              buildTextField("Email", "wasin go@example.com"),
              SizedBox(height: 20),
              buildTextField("Phone Number", "phonenumber"),
              SizedBox(height: 20),
              buildTextField("Address", "Address"),
              SizedBox(height: 20),
              buildTextField("GST", "22AAAAA0000A1Z5"),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Implement the save functionality
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Save',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String labelText, String placeholder) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: labelText,
        hintText: placeholder,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        filled: true,
        fillColor: Colors.grey[200],
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.grey[400]!),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $labelText';
        }
        return null;
      },
    );
  }
}

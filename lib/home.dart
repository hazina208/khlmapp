import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:khlm_app/amani/screens/amani.dart';
import 'package:khlm_app/upendo/screens/upendo.dart';
import 'package:khlm_app/uzalishaji/screens/uzalishaji.dart';
import 'package:khlm_app/mengine/mengine.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  Widget build(BuildContext context) {
    // Get screen size using MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'MSISITIZO WA KANISA HALISI',
          style: TextStyle(
            fontSize: screenWidth * 0.06, // Responsive font size (6% of screen width)
          ),
        ),
        backgroundColor: Colors.blueAccent,
        
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: [
            _buildDrawerItem(
              context: context,
              title: 'UPENDO ULIOPITILIZA',
              destination: const Upendo(),
              fontSize: screenWidth * 0.045, // Responsive font size
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),
            _buildDrawerItem(
              context: context,
              title: 'AMANI',
              destination: const Amani(),
              fontSize: screenWidth * 0.045,
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),
            _buildDrawerItem(
              context: context,
              title: 'IBADA NI UZALISHAJI',
              destination: const Uzalishaji(),
              fontSize: screenWidth * 0.045,
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),
            _buildDrawerItem(
              context: context,
              title: 'MENGINE YANAYOSISITIZWA',
              destination: const Mengine(),
              fontSize: screenWidth * 0.045,
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),
           
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(screenWidth * 0.08), // Responsive margin (8% of screen width)
              child: Image.asset(
                'assets/picha/babahalisi.jpg',
                width: screenWidth * 0.9, // 90% of screen width
                height: isPortrait ? screenHeight * 0.3 : screenHeight * 0.5, // Adjust height based on orientation
                fit: BoxFit.cover,
              ),
            ),

            
            Container(
              margin: EdgeInsets.all(screenWidth * 0.08),
              child: Image.asset(
                'assets/picha/kikao.jpeg',
                width: screenWidth * 0.9,
                height: isPortrait ? screenHeight * 0.3 : screenHeight * 0.5,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build drawer items
  Widget _buildDrawerItem({
    required BuildContext context,
    required String title,
    required Widget destination,
    required double fontSize,
    required EdgeInsets margin,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
      child: Container(
        alignment: Alignment.centerLeft,
        margin: margin,
        child: Text(
          title,
          style: TextStyle(
            color: Colors.black,
            fontSize: fontSize,
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:khlm_app/mengine/kanisajamii/screens/kanisajamii.dart';
import 'package:khlm_app/mengine/kanisataifa/screens/kanisataifa.dart';
import 'package:khlm_app/mengine/matukio/screens/matukio.dart';
import 'package:khlm_app/mengine/sauti/screens/sauti.dart';
import 'package:khlm_app/mengine/sifa/screens/sifa.dart';
import 'package:khlm_app/mengine/habarijema/screens/habarijema.dart';

class Mengine extends StatefulWidget {
  const Mengine({super.key});

  @override
  State<Mengine> createState() => _MengineState();
}

class _MengineState extends State<Mengine> {

  @override
  Widget build(BuildContext context) {
    // Get screen size using MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'MENGINE YANAYOSISITIZWA NA KANISA HALISI',
          style: TextStyle(
            fontSize: screenWidth * 0.06, // Responsive font size (6% of screen width)
          ),
        ),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context); // Navigate back when pressed
            },
          ),
        ],
        
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: [
           
            _buildDrawerItem(
              context: context,
              title: 'KANISA NA JAMII',
              destination: const KanisaJamii(),
              fontSize: screenWidth * 0.045,
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),

            _buildDrawerItem(
              context: context,
              title: 'KANISA NA TAIFA',
              destination: const KanisaTaifa(),
              fontSize: screenWidth * 0.045,
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),
             _buildDrawerItem(
              context: context,
              title: 'SAUTI',
              destination: const Sauti(),
              fontSize: screenWidth * 0.045, // Responsive font size
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),
            _buildDrawerItem(
              context: context,
              title: 'SIFA',
              destination: const Sifa(),
              fontSize: screenWidth * 0.045,
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),
            _buildDrawerItem(
              context: context,
              title: 'HABARI JEMA',
              destination: const HabariJema(),
              fontSize: screenWidth * 0.045,
              margin: EdgeInsets.only(left: screenWidth * 0.04, top: screenHeight * 0.02),
            ),

            _buildDrawerItem(
              context: context,
              title: 'MATUKIO',
              destination: const Matukio(),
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
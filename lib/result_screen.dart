import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 24, left: 22, right: 22),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Your Result',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      
          SizedBox(height: 24),
      
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 24,right: 24),
              decoration: BoxDecoration(
                color: const Color(0xFF323244),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  SizedBox(height: 56),
      
                  Text(
                    'Normal',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF24D876),
                    ),
                  ),
      
                  SizedBox(height: 32),
      
                  Text(
                    '19.2',
                    style: TextStyle(
                      fontSize: 66,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
      
                  SizedBox(height: 55),
      
                  Padding(
                    padding: EdgeInsets.only(left: 50,right: 50),
                    child: Text(
                      'You Have a Normal Body Weight,\nGood Job.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF8D8D9E),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      
          SizedBox(height: 49),
      
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              height: 100,
              alignment: Alignment.center,
              decoration:  BoxDecoration(
                color: Color(0xFFE83D68),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: const Text(
                'Re - Calculate',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),

      backgroundColor: Color(0xFF1C2135),
      appBar: AppBar(
        backgroundColor: Color(0xFF24263B),
        title: Center(
          child: Text(
            'BMI Calculator',
            style: TextStyle(color: Colors.white, fontWeight: .w600),
          ),
        ),
      ),
    );
  }
}

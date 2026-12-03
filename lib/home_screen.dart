import 'package:flutter/material.dart';
import 'model.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double height = 150;
  int weight = 60;
  int age = 26;
  bool isFemale = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 0),
        child: Column(
          spacing: 24,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: Row(
                spacing: 24,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFF24263B),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      height: 186,
                      child: Column(
                        spacing: 8,
                        children: [
                          Icon(Icons.male, size: 130, color: Colors.white),
                          Text(
                            'Male',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 194, 185, 185),
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFF333244),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      height: 186,
                      child: Column(
                        spacing: 8,
                        children: [
                          Icon(Icons.female, size: 130, color: Colors.white),
                          Text(
                            'Female',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 194, 185, 185),
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFF333244),
                  borderRadius: BorderRadius.circular(16),
                ),
                height: 189,
                width: .infinity,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    spacing: 12,
                    children: [
                      // SizedBox(height: 16),
                      Text(
                        'Height',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 194, 185, 185),
                          fontSize: 20,
                          fontWeight: .w300,
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: height.toInt().toString(),
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                            WidgetSpan(
                              child: Padding(
                                padding: EdgeInsets.only(left: 5),
                                child: Text(
                                  'cm',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SliderTheme(
                        data: SliderThemeData(
                          trackHeight: 2,
                          thumbShape: RoundSliderThumbShape(
                            enabledThumbRadius: 5,
                          ),
                          overlayShape: SliderComponentShape.noOverlay,
                        ),
                        child: Slider(
                          value: height,
                          min: 100,
                          max: 220,
                          activeColor: Color(0xFFE83D70),
                          onChanged: (value) {
                            setState(() {
                              height = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: Row(
                spacing: 24,
                children: [
                  Expanded(
                    child: Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: Color(0xFF24263B),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          spacing: 12,
                          children: [
                            Text(
                              'Weight',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: .w300,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '$weight',
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                            Row(
                              spacing: 60,
                              children: [
                                CircleAvatar(
                                  backgroundColor: Color(0xFF8B8C9E),
                                  child: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        if (weight > 1) weight--;
                                      });
                                    },
                                    icon: Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                CircleAvatar(
                                  backgroundColor: Color(0xFF8B8C9E),
                                  child: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        weight++;
                                      });
                                    },
                                    icon: Icon(Icons.add, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: Color(0xFF24263B),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          spacing: 12,
                          children: [
                            Text(
                              'Age',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: .w300,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '$age',
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: .bold,
                                color: Colors.white,
                              ),
                            ),
                            Row(
                              spacing: 60,
                              children: [
                                CircleAvatar(
                                  backgroundColor: Color(0xFF8B8C9E),
                                  child: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        if (age > 1) age--;
                                      });
                                    },
                                    icon: Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                CircleAvatar(
                                  backgroundColor: Color(0xFF8B8C9E),
                                  child: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        age++;
                                      });
                                    },
                                    icon: Icon(Icons.add, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
              width: .infinity,
              height: 82,
              child: ElevatedButton(
                onPressed: () {
                  BmiModel bmi = BmiModel(
                    age: age,
                    height: height,
                    weight: weight,
                    isFemale: isFemale,
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultScreen(bmi: bmi),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFE83D67),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                ),
                child: Text(
                  'Calculate',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: .bold,
                  ),
                ),
              ),
            ),
          ],
        ),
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

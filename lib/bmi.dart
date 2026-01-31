import 'package:flutter/material.dart';

class Bmi extends StatefulWidget {
  const Bmi({super.key});

  @override
  State<Bmi> createState() => _BmiState();
}

class _BmiState extends State<Bmi> {
  TextEditingController hcontroller = TextEditingController();
  TextEditingController wController = TextEditingController();
  String result = "";
  void calculateBMI() {
    double height = double.parse(hcontroller.text) / 100;
    double weight = double.parse(wController.text);
    double bmi = weight / (height * height);
    setState(() {
      result = "Your BMI is:${bmi.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 248, 150, 22),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30),
            Text(
              "BMI Calculator",
              style: TextStyle(color: Colors.white, fontSize: 32),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 500,
              width: 400,
              child: Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      TextField(
                        controller: hcontroller,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(style: BorderStyle.solid),
                          ),
                          prefixIcon: Icon(Icons.height),
                          labelText: "Height(cm)",
                          fillColor: const Color.fromARGB(255, 233, 217, 217),
                          filled: true,
                          labelStyle: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      TextField(
                        controller: wController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(1),
                            borderSide: BorderSide(style: BorderStyle.solid),
                          ),
                          prefixIcon: Icon(Icons.monitor_weight),
                          labelText: "Weight(kg)",
                          fillColor: const Color.fromARGB(255, 233, 217, 217),
                          filled: true,
                          labelStyle: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                      ),
                      SizedBox(height: 80),
                      ElevatedButton(
                        onPressed: () {
                          calculateBMI();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Calculate",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                        Text(
              result,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
                    ],
                  ),
                ),
              ),
            ),
          
          ],
        ),
      ),
    );
  }
}

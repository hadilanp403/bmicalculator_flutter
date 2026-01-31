import 'package:bmicalculator/bmi.dart';
import 'package:flutter/material.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1000,
      width: 600,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Color.fromARGB(255, 248, 150, 22)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 350),
          Text(
            "BMI \n Calculator",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              decoration: TextDecoration.none
            ),
          ),
          SizedBox(height: 20),
          Text(
            "Calculate your Body Mass Index!",
            textAlign: TextAlign.justify,
            style: TextStyle(fontSize: 16, color: Colors.white,decoration: TextDecoration.none),
          ),
          SizedBox(height: 80),
          SizedBox(height: 60,width: 200,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Bmi(),));},
              child: Text("Get Started",style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold),),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

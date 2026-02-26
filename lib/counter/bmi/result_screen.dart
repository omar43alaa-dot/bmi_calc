
import 'package:bmi_calc/counter/bmi/bmi_screen.dart';
import 'package:bmi_calc/counter/bmi/colors.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});
  final double result;
  String getClassi() {
    if (result < 18.5) {
      return "Under weight";
    } else if (result <= 24.9) {
      return 'Healty weight';
    } else if (result <= 24.9) {
      return 'Overweight';
    } else {
      return "obese";
    }
  }

  Color getcolors() {
    if (result < 18.5) {
      return Colors.yellow;
    } else if (result <= 24.9) {
      return Colors.green;
    } else if (result <= 24.9) {
      return Colors.deepOrange;
    } else {
      return Colors.red;
    }
  }

  String bmiMessage() {
    if (result < 18.5) {
      return "Your body weight is below normal.\nTry to eat balanced meals and gain weight gradually.";
    } else if (result <= 24.9) {
      return "Your body weight is absolutely normal.\nGood job! Keep maintaining your healthy lifestyle.";
    } else if (result <= 24.9) {
      return "Your body weight is above normal.\nConsider regular exercise and healthier food choices.";
    } else {
      return "Your body weight is much higher than normal.\nA structured diet and medical guidance are strongly recommended.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        backgroundColor: AppColors.bgColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: Colors.white),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your result",
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
            SizedBox(height: 40),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cardcolor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    children: [
                      Expanded(
                        child: Text(
                          getClassi(),
                          style: TextStyle(color: getcolors(), fontSize: 30),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          "${result.toStringAsFixed(2)}",
                          style: TextStyle(color: Colors.white, fontSize: 50),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              bmiMessage(),
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      Row(),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 100,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => BmiScreen()),
                  );
                },
                child: Text(
                  "Recalcuate",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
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

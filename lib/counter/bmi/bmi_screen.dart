import 'package:bmi_calc/counter/bmi/result_screen.dart';
import 'package:bmi_calc/widgets/card_details.dart';
import 'package:bmi_calc/counter/bmi/colors.dart';
import 'package:bmi_calc/widgets/details_w_hcard.dart';
import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  int weight = 60;
  int age = 25;
  int height = 180;
  bool isselcted = true;
  double result=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        backgroundColor: AppColors.bgColor,
        centerTitle: true,
        title: Text(
          "Bmi Calculator ",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            _gender_selection(),
            SizedBox(height: 16),
            _height_selection(),
            SizedBox(height: 16),
            _weightAndAgeSelection(),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(14),
                  ),
                ),
                onPressed: () {
                  result = (weight / (height * height) * 10000);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ResultScreen(result: result,)),
                  );
                },
                child: const Text(
                  "Calcluate",
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Expanded _weightAndAgeSelection() {
    return Expanded(
      child: Row(
        children: [
          detailsWHcard(
            text: "Weight",
            value: weight,
            onAdd: () {
              setState(() {
                weight++;
              });
            },
            onRemove: () {
              setState(() {
                weight--;
              });
            },
          ),
          SizedBox(width: 16),
          detailsWHcard(
            text: "Age",
            value: age,
            onAdd: () {
              setState(() {
                age++;
              });
            },
            onRemove: () {
              setState(() {
                age--;
              });
            },
          ),
        ],
      ),
    );
  }

  Expanded _gender_selection() {
    return Expanded(
      child: Row(
        children: [
          card_details(
            gender: "Male",
            icon: Icons.male,
            onpress: () {
              setState(() {
                isselcted = true;
              });
            },
            isselctred: isselcted,
          ),
          const SizedBox(width: 16),
          card_details(
            gender: "Female",
            icon: Icons.female,
            onpress: () {
              setState(() {
                isselcted = false;
              });
            },
            isselctred: !isselcted,
          ),
        ],
      ),
    );
  }

  Expanded _height_selection() {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardcolor,
          borderRadius: BorderRadius.circular(15),
        ),

        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("height", style: TextStyle(color: Colors.white)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  "$height",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                Text("cm", style: TextStyle(color: Colors.white, fontSize: 15)),
              ],
            ),
            Slider(
              value: height.toDouble(),
              onChanged: (value) {
                setState(() {
                  height = value.toInt();
                });
              },
              min: 80,
              max: 220,

              activeColor: AppColors.primaryColor,
              inactiveColor: AppColors.greycolor,
            ),
          ],
        ),
      ),
    );
  }
}

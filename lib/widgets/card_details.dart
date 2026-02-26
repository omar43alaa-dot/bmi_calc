import 'package:bmi_calc/counter/bmi/colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class card_details extends StatelessWidget {
  card_details({
    super.key,
    required this.gender,
    required this.icon,
    required this.onpress,
    required this.isselctred,
  });
  final String gender;
  final IconData icon;
  final Function() onpress;
  bool isselctred;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onpress,
        child: Container(
          decoration: BoxDecoration(
            color: isselctred ? AppColors.primaryColor : AppColors.cardcolor,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 100, color: Colors.white),
              Text(
                "$gender",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

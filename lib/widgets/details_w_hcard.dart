import 'package:bmi_calc/counter/bmi/colors.dart';
import 'package:flutter/material.dart';

class detailsWHcard extends StatelessWidget {
  const detailsWHcard({
    super.key,
    required this.text,
    required this.value,
    required this.onAdd,
    required this.onRemove,
  });
  final String text;
  final int value;
  final Function() onAdd;
  final Function() onRemove;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardcolor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$text", style: TextStyle(color: Colors.white)),
            Text(
              value.toString(),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filled(
                  onPressed: onRemove,
                  icon: Icon(Icons.remove),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.greycolor,
                  ),
                ),
                IconButton.filled(
                  onPressed: onAdd,
                  icon: Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.greycolor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

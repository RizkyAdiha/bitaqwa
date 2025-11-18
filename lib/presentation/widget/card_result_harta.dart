import 'package:flutter/material.dart';

class CardResultHarta extends StatelessWidget {
  final String title;
  final String result;
  final Color color;


  const CardResultHarta({super.key, required this.title, required this.result, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontFamily: "PoppinsMedium",
              color: Colors.white
            ),
          ),
          SizedBox(height: 32,),
          Text(
            result,
            style: TextStyle(
                fontSize: 18,
                fontFamily: "PoppinsBold",
                color: Colors.white
            ),
          )
        ],
      ),
    );
  }
}

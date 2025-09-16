import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  Color color_box;
  String text;
  String scorePlayer;
   CustomContainer({required this.color_box, required this.text, required this.scorePlayer});

  @override
  Widget build(BuildContext context) {
    return Container(

      decoration: BoxDecoration(
        color: color_box,
        borderRadius: BorderRadius.circular(15)
      ),
      width: 120,
      height: 120,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(text,
                    style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
            ),),
          ),
          Text('$scorePlayer',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.black,
          )),
        ]
      ),
    );
  }
}

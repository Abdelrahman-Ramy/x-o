import 'package:flutter/material.dart';

class CusttomButtom extends StatelessWidget {
  String text;
  Function onButtonClick;
  int index;
  CusttomButtom({
    required this.text,
    required this.onButtonClick,
    required this.index,});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        backgroundColor: Color(0xff43115B)
      ),
      onPressed: () {
        onButtonClick(index);
      },
      child: text == 'X'?Text(text,
          style: TextStyle(
            fontSize: 55,
            fontWeight: FontWeight.bold,
            color: Color(0xff48d1fc),
          )):Text(text,
          style: TextStyle(
            fontSize: 55,
            fontWeight: FontWeight.bold,
            color: Color(0xffe1bd00),
          )),
    );
  }
}

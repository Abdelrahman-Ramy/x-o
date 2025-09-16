import 'package:flutter/material.dart';
import 'custom_container.dart';
import 'custtom_buttom.dart';

class XoGameScreen extends StatefulWidget {
  static const String routeName = 'home';

   XoGameScreen({super.key});

  @override
  State<XoGameScreen> createState() => _XoGameScreenState();
}

class _XoGameScreenState extends State<XoGameScreen> {
  List<String> boardState = [
    '','','',
    '','','',
    '','','',
  ];
  int player1Score = 0;
  int player2Score = 0;
  int draw = 0;

  @override
  Widget build(BuildContext context) {
    XoGameArgs args = ModalRoute.of(context)?.settings.arguments as XoGameArgs;
    // var args = ModalRoute.of(context)?.settings.arguments;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff2B0040),
        elevation: 0,
      ),
      backgroundColor: Color(0xff2B0040),
      body: Column(
        children: [
          Expanded(
            child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomContainer(color_box: Color(0xff48d1fc), text:  '${args.xoPlayer1Name} (X)',scorePlayer: '$player1Score',),
                CustomContainer(color_box: Color(0xffbadaf7), text: 'Draw',scorePlayer: '$draw',),
                CustomContainer(color_box: Color(0xffe1bd00), text: '${args.xoPlayer2Name} (O)',scorePlayer: '$player2Score'),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: GridView(
                scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20
                  ),
                children: [
                  CusttomButtom(text: boardState[0],index: 0,onButtonClick: onButtonClicked,),
                  CusttomButtom(text: boardState[1],index: 1,onButtonClick: onButtonClicked,),
                  CusttomButtom(text: boardState[2],index: 2,onButtonClick: onButtonClicked,),
                  CusttomButtom(text: boardState[3],index: 3,onButtonClick: onButtonClicked,),
                  CusttomButtom(text: boardState[4],index: 4,onButtonClick: onButtonClicked,),
                  CusttomButtom(text: boardState[5],index: 5,onButtonClick: onButtonClicked,),
                  CusttomButtom(text: boardState[6],index: 6,onButtonClick: onButtonClicked,),
                  CusttomButtom(text: boardState[7],index: 7,onButtonClick: onButtonClicked,),
                  CusttomButtom(text: boardState[8],index: 8,onButtonClick: onButtonClicked,),
                ],

              ),
            ),
          )
        ],
      )

    );
  }

  int counter = 0;
  void onButtonClicked(int index) {
    if(boardState[index].isNotEmpty){
      return;
    }
    if(counter % 2 == 0){
      boardState[index] = 'X';
    }else{
      boardState[index] = 'O';
    }
    counter++;
    if(checkWinner('X')){
      player1Score += 1;
      initBoard();
    }else if(checkWinner('O')){
      player2Score += 1 ;
      initBoard();
    }else if(counter == 9){
      draw++;
      initBoard();
    }
    setState(() {

    });
  }

  bool checkWinner(String symbol){
    // rows
    for(int i=0; i<9; i+=3){
      if(boardState[i] == symbol &&
         boardState[i+1] == symbol &&
         boardState[i+2] == symbol){
        return true;
      }
    }

    // colum
    for(int i=0; i<3; i++){
      if(boardState[i] == symbol &&
          boardState[i+3] == symbol &&
          boardState[i+6] == symbol){
        return true;
      }
    }

    // diagonal
    if(boardState[2] == symbol &&
       boardState[4] == symbol &&
       boardState[6] == symbol){
      return true;
    }if(boardState[0] == symbol &&
        boardState[4] == symbol &&
        boardState[8] == symbol){
      return true;
    }
    return false;
  }

  void initBoard() {
    boardState = [
      '','','',
      '','','',
      '','','',
    ];
    counter = 0;
  }

}

class XoGameArgs{
  String xoPlayer1Name;
  String xoPlayer2Name;

  XoGameArgs({
  required this.xoPlayer1Name,
  required this.xoPlayer2Name
  });
}


import 'package:flutter/material.dart';
import 'package:xo_game/xo_game_screen.dart';

class PlayerScreen extends StatelessWidget {
  static const String routeName = 'player';
  String player1Name = '';
  String player2Name = '';
  PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff5A1E76),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(child: Image.asset(
            width: 350,
            height: 350,
              'assets/images/logo.png')),
          Padding(
            padding: const EdgeInsets.all(25),
            child: TextFormField(
              onChanged: (text) {
                player1Name = text;
              },
              style: TextStyle(
                  color: Color(0xff48d1fc),
                  fontSize: 22
              ),
              decoration: InputDecoration(
                labelText: 'Player1 Name - X',
                labelStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 22,
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xff48d1fc)
                  ),
                  borderRadius: BorderRadius.circular(20)
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(25),
            child: TextFormField(
              onChanged: (text) {
                player2Name = text;
              },
              style: TextStyle(
                  color: Color(0xffe1bd00),
                  fontSize: 22
              ),
              decoration: InputDecoration(
                labelText: 'Player2 Name - O',
                labelStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 22,
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xffe1bd00),
                  ),
                  borderRadius: BorderRadius.circular(20)
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(28),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  backgroundColor: Color(0xff43115B)
              ),
                onPressed: (){
                Navigator.of(context).pushNamed(XoGameScreen.routeName,
                arguments: XoGameArgs(
                    xoPlayer1Name: player1Name,
                    xoPlayer2Name: player2Name)
                );
                },
                child: Text(
                  "Let's Play",
                  style: TextStyle(fontSize: 22),
                )),
          )
        ],
      ),
    );
  }
}

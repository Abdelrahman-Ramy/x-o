import 'package:flutter/material.dart';
import 'package:xo_game/player_screen.dart';
import 'package:xo_game/xo_game_screen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: PlayerScreen.routeName,
      theme: ThemeData(
        useMaterial3: false
      ),
      routes: {
        XoGameScreen.routeName : (context)=> XoGameScreen(),
        PlayerScreen.routeName : (context)=> PlayerScreen(),


      },

    );
  }
}
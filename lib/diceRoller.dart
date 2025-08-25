import 'package:flutter/material.dart';
import 'dart:math';


class DiceRoller extends StatefulWidget{
  const DiceRoller({super.key});

  @override
  State<DiceRoller>createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller>{
  var activeDiceImage = 'assets/images/dice-1.png';

  void rollDoice(){
    var diceRoll = Random().nextInt(6) + 1;
    setState(() {
      activeDiceImage = 'assets/images/dice-$diceRoll.png';
    });
    
    
  }

  @override
  Widget build(context) {
    return Column(
              mainAxisSize: MainAxisSize.min ,
              children:[
              Image.asset(activeDiceImage,width: 200),
              const SizedBox(height:40),
              TextButton(onPressed: rollDoice ,
                style: TextButton.styleFrom(
                  // padding: EdgeInsets.only(top: 20) ,
                  foregroundColor: const Color.fromARGB(255, 59, 19, 7), textStyle: TextStyle(fontSize: 30)),
                child: Text('Roll Dice'),)
          ] 
    );
  }

}
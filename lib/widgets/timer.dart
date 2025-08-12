import 'package:chess/controller/board_controller.dart';
import 'package:flutter/material.dart';
import 'dart:async'as dt;
class Timer extends StatefulWidget {
  Timer({super.key,required this.board,required this.isWhight});
  BoardController board ;
  bool isWhight;
  @override
  State<Timer> createState() => _TimerState();
}

class _TimerState extends State<Timer> {
  late dt.Timer _timer;
  late int _seconds=10;
  void startTimer() {
    if(mounted&&widget.board.whiteTime>0&& widget.board.blackTime>0){
      _seconds = widget.isWhight?widget.board.whiteTime:widget.board.blackTime;
  final oneSec =  Duration(seconds: 1);
  _timer = dt.Timer.periodic(
    oneSec,
    (dt.Timer timer) {
      if (_seconds == 0) {
        setState(() {
          timer.cancel();
        });
      } else {
        setState(() {
          if( widget.board.isWhiteTurn&&widget.isWhight) {
            widget.board.whiteTime=_seconds;
            _seconds--;
            }
            else if((!widget.board.isWhiteTurn)&&(!widget.isWhight)) {
              widget.board.blackTime=_seconds;
              _seconds--;
              }
        });
      }
    },
  );
    }
}
@override
void dispose() {
  _timer.cancel();
  super.dispose();
}
@override
  void initState() {
    startTimer();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
  int minutes = _seconds~/60;
  int sec = _seconds%60;
    return Text("${"$minutes".padLeft(2,'0')}:${"$sec".padLeft(2,'0')}" ,style: TextStyle(color: Colors.white,fontSize: 20),);
  }
}
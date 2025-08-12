import 'package:chess/board.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: Image.asset('images/logo/background.png').image, fit: BoxFit.cover),
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 300,
                    width: MediaQuery.of(context).size.width,
                      child:
                       Image.asset("images/logo/chess_logo.png",),
                  ),
                  Text("Chess Game",style: TextStyle(color: Colors.white,fontSize: 20),),
                  SizedBox(height:100 ),
                  TextButton(style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.grey.shade800),padding: WidgetStateProperty.all(EdgeInsets.symmetric(horizontal: 23)),minimumSize: WidgetStateProperty.all(Size.copy(Size(250, 42)))), onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Board()));
                  }, child: Text("Start Game",style: TextStyle(fontSize:20,color: Colors.white),)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
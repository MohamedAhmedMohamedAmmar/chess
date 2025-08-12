
import 'package:chess/controller/board_controller.dart';
import 'package:chess/types/pices.dart';
import 'package:flutter/material.dart';

class Board extends StatefulWidget {
  const Board({super.key});

  @override
  State<Board> createState() => _BoardState();
}

class _BoardState extends State<Board> {
   BoardController _boardController = BoardController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("",style: TextStyle(color: Colors.grey),), elevation: 0,backgroundColor: Colors.transparent,actions: [IconButton(onPressed: (){}, icon:  Icon(Icons.settings))],),
        body: Column(
          children: [
            SizedBox(height: 130,
            child: Column(
              children: [
                _boardController.whiteTimer,
                Row(
                  children: [
                          SizedBox(width: MediaQuery.of(context).size.width,  child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 12,mainAxisSpacing: 10), shrinkWrap: true, itemCount: _boardController.whiteCapturedPices.length,itemBuilder: (context, index) =>Container(child:Image.asset(_boardController.whiteCapturedPices[index].filePath),) ,),)
                    ],
                )
              ],
            ),
            
            ),
            
            SizedBox( 
              child: Center(
                child: SizedBox(
                  height: 430-13,
                  child: GridView.builder(gridDelegate: 
                  SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 8),
                  itemCount: 8*8,
                  itemBuilder: (context, index) {
                  int rowNum = index ~/ 8;
                  int colNum = index % 8;
                     bool isSuggestionMove = _boardController.isSuggestionMove(rowNum, colNum);
                    ChessPices? pice = _boardController.getPieceAt(colNum, rowNum);
                    bool isCheck =  false ;
                    if (pice!=null&&pice.type==PicesType.king) {
                      isCheck=pice.isWhite?_boardController.queenPiceWhite["isCheck"]:_boardController.queenPiceBlack["isCheck"];
                    }
                    return GestureDetector(
                      onTap: () async{
                        if (isSuggestionMove) {
                         await  _boardController.move( colNum,rowNum,isSuggestionMove,pice,context);
                        }else if(pice!=null){
                          _boardController.ChangeActiveMove(pice);
                        }
                          setState(() {
                          });
                        },
                  
                      child: Container(color:(_boardController.selectedPice!=null?(pice != _boardController.selectedPice):true)?(pice!=null&&isSuggestionMove? Colors.redAccent:(((index ~/ 8)+(index%8))%2==0)? Colors.black:Colors.grey):Colors.lightBlueAccent,child:Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(width: 10,height: 10, decoration: BoxDecoration( borderRadius: BorderRadius.all(Radius.circular(15)), color: isSuggestionMove?Colors.blue:Colors.transparent,),),
                      pice!=null?Container(color:isCheck? Colors.red:Colors.transparent,child:Image.asset(pice.filePath),):Text("")
                      ],
                      )),
                    );
                    }
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            Expanded(
              child: Column(
                children: [
                  _boardController.blackTimer,
                  Row(
                    children: [
                          SizedBox(width: MediaQuery.of(context).size.width,  child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 12, mainAxisSpacing: 10), shrinkWrap: true, itemCount: _boardController.blackCapturedPices.length,itemBuilder: (context, index) =>Container(child:Image.asset(_boardController.blackCapturedPices[index].filePath),) ,),)
                  
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
               child: Padding(
              padding: const EdgeInsets.only(left:13.0,),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15,right: 30),
                    child: Text("Turn: ${_boardController.isWhiteTurn?"white":"black"}",style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold,color: Colors.white)),
                  )
                ],
              ),
            ),),
          ],
        ),
      ),
    );
  }
}
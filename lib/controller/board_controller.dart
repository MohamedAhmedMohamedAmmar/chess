import 'package:chess/types/pices.dart';
import 'package:chess/widgets/timer.dart';
import 'package:flutter/material.dart';

class SuggestionMove{
  int row;
  int col;
  SuggestionMove({required this.row, required this.col});
}
class BoardController {
  late Timer whiteTimer ;
  late Timer blackTimer ;
  bool isWhiteTurn = false;
   List<ChessPices> board = [];
   List<ChessPices> whitePices=[];
   List<ChessPices> blackPices=[];
   ChessPices? selectedPice;
   ChessPices? movedPice;
   List<SuggestionMove> suggestions = [];
   bool isGameEnd = false;
   List<ChessPices> blackCapturedPices = [];
   List<ChessPices> whiteCapturedPices = [];
   int whiteTime = 60*10;
   int blackTime = 60*10;
   Map queenPiceWhite ={
    "pice":null,
    "isCheck": false,
    "isMate": false,
    "checkPice":null,
    "moves":[]
   };  
   Map queenPiceBlack ={
    "pice":null,
    "isCheck": false,
    "isMate": false,
    "checkPice":null,
    "moves":[]
   };  
   void _init(){
    _generateWhite();
    _generateBlack();
    board.addAll([...whitePices,...blackPices]);
    _activeSuggetionMove();
  }
  bool isSuggestionMove(int row, int col){
    return suggestions.any((element) =>
    element.row == row && element.col == col
    );
  }
  void ChangeActiveMove(ChessPices pice){
  if (pice.isWhite&&!isWhiteTurn) {
    return;
  }else if(!pice.isWhite&&isWhiteTurn){
    return;
  }
    selectedPice = pice;
    if(pice.type== PicesType.pawn){
    _activePawnMove(pice);
    }
    List<SuggestionMove> newSuggestions =pice.type == PicesType.pawn?pice.suggestionMoves[0] : _filterdMoves(pice.suggestionMoves,isWhiteTurn,pice.type);
    suggestions =(isWhiteTurn?queenPiceWhite["isCheck"]:queenPiceBlack["isCheck"])? getCommonMoves(newSuggestions,isWhiteTurn?queenPiceWhite["moves"]:queenPiceBlack["moves"]):newSuggestions;//.where((element)=>board.where((test)=>test.x==element.col&&element.row==test.y&&(test.isWhite==isWhiteTurn)).isEmpty).toList();
      
}
List<SuggestionMove> getCommonMoves(List<SuggestionMove> list1, List<SuggestionMove> list2) {
  return selectedPice!.type== PicesType.king? list1.where((move1) => 
    list2.where((move2) => (move1.row == move2.row && move1.col == move2.col)).isEmpty
  ).toList():list1.where((move1) => 
    list2.any((move2) => move1.row == move2.row && move1.col == move2.col)
  ).toList();
}
void displaySuggetion(List<List<SuggestionMove>> suggestionMoves){
  print(suggestionMoves.length);
  for( var suggestion in suggestionMoves) {
    for (var move in suggestion) {
    print("y:${move.row.toString()} --- x:${move.col.toString()}");
    }
  }
}
List<SuggestionMove> _filterdMoves(List<List<SuggestionMove>> suggestions,bool isWhiteTurn,PicesType type) {
  List<SuggestionMove> moves = [];
  if(type!= PicesType.pawn){

  suggestions.forEach((element){
    for(var el in element){
      bool isWhite = false;
      if(board.where((test){if(test.x==el.col&&el.row==test.y&&!(test.isWhite==isWhiteTurn)) {isWhite=true;} return test.x==el.col&&el.row==test.y&&(test.isWhite==isWhiteTurn);}).isEmpty){
        moves.add(el);
        if(isWhite) break;
      }else{
        break;
      }
      }
  });
  }
  return moves;

}
  void _generateWhite(){
    whitePices.addAll(List.generate(2, (i)=>ChessPices(x:i*7,y:0,type:PicesType.rook,isWhite:true,filePath: "images/white/rook.png",suggestionMoves: [],id: i)));
    whitePices.addAll(List.generate(2, (i)=>ChessPices(x:i*5+1,y:0,type:PicesType.knight,isWhite:true,filePath: "images/white/knight.png",suggestionMoves: [],id: i+2)));
    whitePices.addAll(List.generate(2, (i)=>ChessPices(x:i*3+2,y:0,type:PicesType.bishop,isWhite:true,filePath: "images/white/bishop.png",suggestionMoves: [],id: i+4)));
    queenPiceWhite["pice"] =ChessPices(x:3,y:0,type:PicesType.king,isWhite:true,filePath: "images/white/king.png",suggestionMoves: [],id: 7);
    whitePices.add(queenPiceWhite["pice"]!);
    whitePices.add(ChessPices(x:4,y:0,type:PicesType.queen,isWhite:true,filePath: "images/white/queen.png",suggestionMoves: [],id: 8));
    whitePices.addAll(List.generate(8, (i)=> ChessPices(x:i,y:1,type:PicesType.pawn,isWhite: true,filePath: "images/white/pawn.png",suggestionMoves: [],id: i+8)));
  }
  void _generateBlack(){
    blackPices.addAll(List.generate(2, (i)=> ChessPices(x:i*7,y:7,type:PicesType.rook,isWhite: false,filePath: "images/black/rook.png",suggestionMoves: [],id: i)));
    blackPices.addAll(List.generate(2, (i)=> ChessPices(x:i*5+1,y:7,type:PicesType.knight,isWhite: false,filePath: "images/black/knight.png",suggestionMoves: [],id: i+2)));
    blackPices.addAll(List.generate(2, (i)=> ChessPices(x:i*3+2,y:7,type:PicesType.bishop,isWhite: false,filePath: "images/black/bishop.png",suggestionMoves: [],id: i+4)));
    queenPiceBlack["pice"]= ChessPices(x:3,y:7,type:PicesType.king,isWhite: false,filePath: "images/black/king.png",suggestionMoves: [],id: 7);
    blackPices.add(ChessPices(x:4,y:7,type:PicesType.queen,isWhite: false,filePath: "images/black/queen.png",suggestionMoves: [],id: 8));
    blackPices.add(queenPiceBlack["pice"]!);
    blackPices.addAll(List.generate(8, (i)=> ChessPices(x:i,y:6,type:PicesType.pawn,isWhite: false,filePath: "images/black/pawn.png",suggestionMoves: [],id: i+8)));
  }

 Future<void> move(int x , int y,bool isSuggestionMove,ChessPices? pice,BuildContext context) async{
  if(pice!=null){
    pice.isWhite? blackCapturedPices.add(pice):whiteCapturedPices.add(pice);  
    board.remove(pice);
    if(pice.type == PicesType.king){
      isGameEnd=true;
      }
  }


  if (selectedPice != null&&(selectedPice?.isWhite==isWhiteTurn||!(selectedPice?.isWhite==isWhiteTurn))) {
       selectedPice!.x = x;
       selectedPice!.y = y;
      if(selectedPice!=null&&selectedPice?.type == PicesType.pawn&&(selectedPice!.y ==0&&!selectedPice!.isWhite||selectedPice!.y ==7&&selectedPice!.isWhite) ){
        ChessPices pice = ChessPices(x: x, y: y, type: PicesType.rook, isWhite: selectedPice!.isWhite, filePath: "images/${selectedPice!.isWhite?" white":"black"}/rook.png", suggestionMoves: [], id: 9);
        await showDialog(context: context, builder: (context) =>ChoseWidget(pice: pice,)).then((_){
        pice.filePath = "images/${selectedPice!.isWhite?" white":"black"}/${pice.type.toString().replaceFirst("PicesType.", "")}.png";
        int index = board.indexOf(selectedPice as ChessPices);
        updateOnePice(pice);
        board.replaceRange(index, index+1, [pice]);

        });
        }
       updateOnePice(selectedPice!);
       selectedPice = null;
       isWhiteTurn = !isWhiteTurn;
       suggestions = [];
    }
  final black = isKingInCheck(queenPiceBlack, false);
  queenPiceBlack["isCheck"]=  black.isNotEmpty; // Check black king
  queenPiceBlack["moves"]= black;
  displaySuggetion([black]);
  queenPiceWhite=getMoves(queenPiceWhite);
  queenPiceBlack=getMoves(queenPiceBlack);
  isCheckMate(queenPiceWhite,!false);
  isCheckMate(queenPiceBlack,!true);
 }
 List<SuggestionMove> isKingInCheck(Map queen, bool isWhiteKing) {
  for (ChessPices piece in board) {
    if (piece.isWhite == isWhiteKing) continue;
    final validMoves = _filterdMoves(piece.suggestionMoves,!isWhiteKing,piece.type)
        .where((move) => move.row == (queen)["pice"]!.y && move.col == (queen)["pice"]!.x)
        .toList();    
    if (validMoves.isNotEmpty) {
      queen["isCheck"] = validMoves.isNotEmpty;
      queen["moves"] = validMoves;
      queen["checkPice"]= piece;
      return validMoves;
    }
  }
      queen["isCheck"] = false;
      queen["moves"] = [];
      queen["checkPice"]= null;
  
  return [];
}
void isCheckMate(Map queen, bool isWhiteKing) {
  List<dynamic>? moves = queen["moves"];
  if(queen["isCheck"]!= false){

  if(moves==null) return;
  for(var pice in board ){
    List activeMoves;
    if(pice.isWhite==false) continue;
    if(pice.type ==PicesType.queen){
    activeMoves = _filterdMoves(pice.suggestionMoves, isWhiteTurn,pice.type).where((element)=>moves.where((el)=>element.col==el!.col&&el!.row==element.row).isEmpty).toList();
      
    }else{
    activeMoves = _filterdMoves(pice.suggestionMoves, isWhiteTurn,pice.type).where((element)=>moves.where((el)=>element.col==el!.col&&el!.row==element.row).isNotEmpty).toList();
    }
    if(activeMoves.isNotEmpty) {
      print("has a move ${activeMoves.length} ${pice.type} ${pice.isWhite}");
      }
  }
  isGameEnd = true;
  print("check mate");
  }
}
Map getMoves(Map queen) {
  ChessPices pice= queen["pice"];
  ChessPices? checkPice = queen["checkPice"];
  if(checkPice==null) return queen;
List<SuggestionMove> moves=[];
  if(pice.x==checkPice.x){
    // if(pice.y>checkPice.y){
        for(int i=1;i<(pice.y-checkPice.y).abs();i++){
          moves.add(SuggestionMove(row: pice.y>checkPice.y?pice.y-i:pice.y+i, col: pice.x));
        } 
          }else{
    if(pice.x>checkPice.x){
    if(pice.y> checkPice.y){
        for(int i=1;i<(pice.y-checkPice.y).abs();i++){
          moves.add(SuggestionMove(row: pice.y-i, col: pice.x-i));
        }
      }else{
        for(int i=1;i<(pice.y-checkPice.y).abs();i++){
          moves.add(SuggestionMove(row: pice.y+i, col: pice.x-i));
        }
      }

    }else{
      if(pice.y> checkPice.y){
        for(int i=1;i<(pice.y-checkPice.y).abs();i++){
          moves.add(SuggestionMove(row: pice.y-i, col: pice.x+i));
        }
      }else{
        for(int i=1;i<(pice.y-checkPice.y).abs();i++){
          moves.add(SuggestionMove(row: pice.y+i, col: pice.x+i));
        }
      }
    }
  }
  queen["moves"]= moves;
  return queen;
}
  BoardController(){
    _init();
    whiteTime =60*10;
    blackTime =60*10;
    whiteTimer = Timer(board:this , isWhight: true);
    blackTimer = Timer(board:this , isWhight: false);
    
  }
  ChessPices? getPieceAt(int x, int y){
    List<ChessPices> element = board.where((element) =>
    element.x == x && element.y == y).toList();
    return element.isNotEmpty?element[0]:null;
    }
  void movePiceAt(int x, int y, ChessPices pice){
      ChessPices? piece = getPieceAt(x, y);
      if(piece != null){
        piece.x = pice.x;
        piece.y = pice.y;
      }
    }
      void _activePawnMove(ChessPices pice){
        int x=pice.x,  y=pice.y ;
        List<SuggestionMove>moves=[];
        /*
          first: x=x , y=y+1
          second: x=x , y=y+2
          third: x=x-1 , y=y+1
          fourth: x=x+1 , y=y+1
         */
        List<Map<String, int>> possibleMoves = [
          // {'x': x, 'y': selectedPice!.isWhite ? y  : y }, 
          {'x': x, 'y': pice.isWhite ? y + 1 : y - 1}, 
          if ((pice.isWhite && y == 1) || (!pice.isWhite && y == 6)) 
            {'x': x, 'y': pice.isWhite ? y + 2 : y - 2}, 
          {'x': x - 1, 'y': pice.isWhite ? y + 1 : y - 1},
          {'x': x + 1, 'y': pice.isWhite ? y + 1 : y - 1},
        ];

        // Filter out moves that are blocked or invalid
        for (var move in possibleMoves) {
          int newX = move['x']!;
          int newY = move['y']!;
          if (newX < 0 || newX > 7 || newY < 0 || newY > 7) continue;
          if (move['x'] == x) {
            if (!board.any((piece) => piece.x == newX && piece.y == newY)) {
              moves.add(SuggestionMove(row: newY, col: newX));
            }
          } 
          else {
            if (board.any((piece) => piece.x == newX && piece.y == newY && piece.isWhite != selectedPice!.isWhite)) {
              moves.add(SuggestionMove(row: newY, col: newX));
            }
          }
        }
        
        pice.suggestionMoves = [moves];
        }


void _activeSuggetionMove(){
  board.forEach((pice){
      switch (pice.type) {
        case PicesType.pawn:
          _activePawnMove(pice);
        break;
        case PicesType.knight:
        pice.suggestionMoves = [...List.generate(2, (i)=> SuggestionMove(row: pice.y-2, col: pice.x+(1*(i%2==0?-1:1)))).map((el)=>[el]).toList(),...List.generate(2, (i)=> SuggestionMove(row: pice.y+2, col: pice.x+(1*(i%2==0?-1:1)))).map((el)=>[el]).toList(),...List.generate(2, (i)=> SuggestionMove(row: pice.y+(1*(i%2==0?-1:1)), col: pice.x-2)).map((el)=>[el]).toList(),...List.generate(2, (i)=> SuggestionMove(row: pice.y+(1*(i%2==0?-1:1)), col: pice.x+2)).map((el)=>[el]).toList(),];
        break;
        case PicesType.bishop:
        pice.suggestionMoves = [List.generate(8, (i)=>SuggestionMove(row: pice.y+(i+1), col: pice.x+(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x+(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x-(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y+(i+1), col: pice.x-(i+1))),];
        break;
        case PicesType.rook:
        pice.suggestionMoves = [List.generate(8, (i)=>SuggestionMove(row: pice.y, col: pice.x+i+1)),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x)),List.generate(8, (i)=>SuggestionMove(row: pice.y, col: pice.x-(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y+i+1, col: pice.x)),];
        break;
        case PicesType.queen:
        pice.suggestionMoves =[
        List.generate(8, (i)=>SuggestionMove(row: pice.y, col: pice.x+i+1)),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x)),List.generate(8, (i)=>SuggestionMove(row: pice.y, col: pice.x-(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y+i+1, col: pice.x)),
        List.generate(8, (i)=>SuggestionMove(row: pice.y+(i+1), col: pice.x+(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x+(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x-(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y+(i+1), col: pice.x-(i+1))),];
        break;
        case PicesType.king:
        pice.suggestionMoves = [[SuggestionMove(row: pice.y-1, col: pice.x)],[SuggestionMove(row: pice.y+1, col: pice.x)],[SuggestionMove(row: pice.y-1, col: pice.x+1)],[SuggestionMove(row: pice.y+1, col: pice.x+1)],[SuggestionMove(row: pice.y, col: pice.x+1)],[SuggestionMove(row: pice.y-1, col: pice.x-1)],[SuggestionMove(row: pice.y+1, col: pice.x-1)],[SuggestionMove(row: pice.y, col: pice.x-1)],];
        break;
      }
    }
  );
}
void updateOnePice(ChessPices pice){
  switch (pice.type) {
        case PicesType.pawn:
          _activePawnMove(pice);
        break;
        case PicesType.knight:
        pice.suggestionMoves = [...List.generate(2, (i)=> SuggestionMove(row: pice.y-2, col: pice.x+(1*(i%2==0?-1:1)))).map((el)=>[el]).toList(),...List.generate(2, (i)=> SuggestionMove(row: pice.y+2, col: pice.x+(1*(i%2==0?-1:1)))).map((el)=>[el]).toList(),...List.generate(2, (i)=> SuggestionMove(row: pice.y+(1*(i%2==0?-1:1)), col: pice.x-2)).map((el)=>[el]).toList(),...List.generate(2, (i)=> SuggestionMove(row: pice.y+(1*(i%2==0?-1:1)), col: pice.x+2)).map((el)=>[el]).toList(),];
        break;
        case PicesType.bishop:
        pice.suggestionMoves = [List.generate(8, (i)=>SuggestionMove(row: pice.y+(i+1), col: pice.x+(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x+(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x-(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y+(i+1), col: pice.x-(i+1))),];
        break;
        case PicesType.rook:
        pice.suggestionMoves = [List.generate(8, (i)=>SuggestionMove(row: pice.y, col: pice.x+i+1)),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x)),List.generate(8, (i)=>SuggestionMove(row: pice.y, col: pice.x-(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y+i+1, col: pice.x)),];
        break;
        case PicesType.queen:
        pice.suggestionMoves =[
        List.generate(8, (i)=>SuggestionMove(row: pice.y, col: pice.x+i+1)),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x)),List.generate(8, (i)=>SuggestionMove(row: pice.y, col: pice.x-(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y+i+1, col: pice.x)),
        List.generate(8, (i)=>SuggestionMove(row: pice.y+(i+1), col: pice.x+(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x+(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y-(i+1), col: pice.x-(i+1))),List.generate(8, (i)=>SuggestionMove(row: pice.y+(i+1), col: pice.x-(i+1))),];
        break;
        case PicesType.king:
        pice.suggestionMoves = [[SuggestionMove(row: pice.y-1, col: pice.x)],[SuggestionMove(row: pice.y+1, col: pice.x)],[SuggestionMove(row: pice.y-1, col: pice.x+1)],[SuggestionMove(row: pice.y+1, col: pice.x+1)],[SuggestionMove(row: pice.y, col: pice.x+1)],[SuggestionMove(row: pice.y-1, col: pice.x-1)],[SuggestionMove(row: pice.y+1, col: pice.x-1)],[SuggestionMove(row: pice.y, col: pice.x-1)],];
        break;
      }
}

}

class ChoseWidget extends StatelessWidget {
   ChoseWidget({
    super.key,
    required this.pice,
  });
ChessPices  pice;
  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState)  {
        return Dialog(
          backgroundColor: Colors.black,
          child:  Container(
          height: 200,
          width: 200,
          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 20),
          child: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 2,mainAxisSpacing: 30),children: [
            GestureDetector(onTap: () {
              pice.type = PicesType.rook;
              setState((){});
              Navigator.pop(context);
            }, child: Image.asset( "images/black/rook.png",)),
            GestureDetector(onTap: () {
              pice.type = PicesType.queen;
              setState((){});
              Navigator.pop(context);
            }, child:Image.asset( "images/black/queen.png")),
            GestureDetector(onTap: () {
              pice.type = PicesType.bishop;
              setState((){});
              Navigator.pop(context);
            }, child:Image.asset( "images/black/bishop.png")),
            GestureDetector(onTap: () {
              pice.type = PicesType.knight;
              setState((){});
              Navigator.pop(context);
            }, child:Image.asset( "images/black/knight.png")),
          ],),
        ) ,);
      }
    );
  }
}








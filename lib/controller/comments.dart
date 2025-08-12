// List<SuggestionMove> _filterMoves(List<List<SuggestionMove>> moves){
//   List<SuggestionMove> activeMoves=[];
//       for (List<SuggestionMove> movesL in moves) {
//     for(SuggestionMove move in movesL){

//       print(" y:${move.row} x:${move.col}");
//       List<ChessPices> filter = board.where((pice)=>pice.x==move.col&&pice.y==move.row).toList();
//       if (filter.isNotEmpty){
//         if(selectedPice!=null&&filter.where((el)=>el.isWhite==isWhiteTurn).isEmpty){
//       activeMoves.add(move);
//         }
//         break;

//       }
//       activeMoves.add(move);
//   }}
//   return activeMoves;
// }
//   List<SuggestionMove> _activeBishopMove(int x, int y){
//     List<List<SuggestionMove>> moves = [
//       List.generate(8, (i)=>SuggestionMove(row: y+(i+1), col: x+(i+1))),
//       List.generate(8, (i)=>SuggestionMove(row: y-(i+1), col: x+(i+1))),
//       List.generate(8, (i)=>SuggestionMove(row: y-(i+1), col: x-(i+1))),
//       List.generate(8, (i)=>SuggestionMove(row: y+(i+1), col: x-(i+1))),

//     ];
//   return _filterMoves(moves);
//   }
//   List<SuggestionMove> _activeRookMove( int x, int y){
//     List<List<SuggestionMove>> moves = [
//       List.generate(8, (i)=>SuggestionMove(row: y, col: x+i+1)),
//       List.generate(8, (i)=>SuggestionMove(row: y-(i+1), col: x)),
//       List.generate(8, (i)=>SuggestionMove(row: y, col: x-(i+1))),
//       List.generate(8, (i)=>SuggestionMove(row: y+i+1, col: x)),

//     ];
//     print("**************************************");
//     for( List<SuggestionMove> move in moves){
//       for (SuggestionMove m in move){
//         print(" y:${m.row} x:${m.col}");
//       }
//     }
//     print("**************************************");
//   return _filterMoves(moves);
//   }
//   List<SuggestionMove> _activeKnightMove(int x, int y){
//     List<SuggestionMove> moves = [];
//     List<ChessPices> filter = board.where((pice)=>pice.isWhite==selectedPice!.isWhite).toList();
//     moves.addAll(List.generate(2, (i)=> SuggestionMove(row: y-2, col: x+(1*(i%2==0?-1:1)))));
//     moves.addAll(List.generate(2, (i)=> SuggestionMove(row: y+2, col: x+(1*(i%2==0?-1:1)))));
//     moves.addAll(List.generate(2, (i)=> SuggestionMove(row: y+(1*(i%2==0?-1:1)), col: x-2)));
//     moves.addAll(List.generate(2, (i)=> SuggestionMove(row: y+(1*(i%2==0?-1:1)), col: x+2)));
//     moves=moves.where((move)=>!filter.any((el)=>el.x==move.col&&el.y==move.row)).toList();
//     return moves;
//    }
// List<SuggestionMove> _activeQueenMove(int x, int y) {
//   // All possible queen moves (horizontal, vertical, diagonal)
//   List<Map<String, int>> possibleMoves = [
//     {'row': y, 'col': x - 1},    // Left
//     {'row': y, 'col': x + 1},    // Right
//     {'row': y + 1, 'col': x},    // Top
//     {'row': y - 1, 'col': x},    // Bottom
//     {'row': y + 1, 'col': x - 1},// Top-Left
//     {'row': y + 1, 'col': x + 1},// Top-Right
//     {'row': y - 1, 'col': x - 1},// Bottom-Left
//     {'row': y - 1, 'col': x + 1},// Bottom-Right
//   ];
// print(possibleMoves.where((el)=> board.any((element)=>el["row"]==element.y&&el["col"]==element.x)).length
// );  return possibleMoves.where((el)=> board.where((element)=>(el["row"]==element.y&&el["col"]==element.x&&(element.isWhite==isWhiteTurn))).isEmpty)
//       .map((move) => SuggestionMove(row: move['row']!, col: move['col']!))
//       .toList();
// }
//   List<SuggestionMove>  _activeKingMove(int x, int y){
//       List<List<SuggestionMove>> moves = [
//               List.generate(8, (i)=>SuggestionMove(row: y+i, col: x+i)),
//       List.generate(8, (i)=>SuggestionMove(row: y-(i+1), col: x+(i+1))),
//       List.generate(8, (i)=>SuggestionMove(row: y-(i+1), col: x-(i+1),)),
//       List.generate(8, (i)=>SuggestionMove(row: y+(i+1), col: x-(i+1),)),
//       List.generate(8, (i)=>SuggestionMove(row: y, col: x+(i+1),)),
//       List.generate(8, (i)=>SuggestionMove(row: y-(i+1), col: x,)),
//       List.generate(8, (i)=>SuggestionMove(row: y, col: x-(i+1),)),
//       List.generate(8, (i)=>SuggestionMove(row: y+(i+1), col: x,)),
//       List.generate(8, (i)=>SuggestionMove(row: y+(i+1), col: x+(i+1),)),
//       ];

// return _filterMoves(moves);}
/*
List<SuggestionMove> findMovesThatCauseCheck({
  required ChessPices movingPiece,
  required List<SuggestionMove> possibleMoves,
  required List<ChessPices> currentBoard,
  required bool isWhiteTurn,
}) {
  List<SuggestionMove> checkingMoves = [];
  
  // Find the opponent's king position (only need to do this once)
  ChessPices opponentKing = currentBoard.firstWhere(
    (piece) => piece.type ==PicesType.king&& piece.isWhite != isWhiteTurn
  );
  
  for (SuggestionMove move in possibleMoves) {
    // 1. Create a simulated board for this specific move
    List<ChessPices> simulatedBoard = [...currentBoard].toList();
    
    // 2. Remove any piece at the target position
    simulatedBoard.removeWhere((piece) => piece.x == move.col && piece.y == move.row);
    
    // 3. Update the moving piece's position
    var movedPiece = simulatedBoard.firstWhere(
      (p) => p.x == movingPiece.x && p.y == movingPiece.y
    );
    movedPiece.x = move.col;
    movedPiece.y = move.row;
    
    // 4. Check if any piece attacks the king
    bool causesCheck = simulatedBoard.any((piece) {
      if (piece.isWhite == isWhiteTurn && !(piece.type ==PicesType.king)) {
        var moves = _filterdMoves(piece.suggestionMoves,isWhiteTurn);
        return moves.any((m) => m.row == opponentKing.y && m.col == opponentKing.x);
      }
      return false;
    });
    
    if (causesCheck) {
      checkingMoves.add(move);
    }
  }
  
  return checkingMoves;
}

 */
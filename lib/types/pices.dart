import 'package:chess/controller/board_controller.dart';

enum PicesType {queen,king,knight,pawn,rook,bishop}
class ChessPices{
  int id;
  int  x,y;
  PicesType type;
  bool isWhite;
  String filePath;
  List<List<SuggestionMove>> suggestionMoves;
  ChessPices({required this.x,required this.y,required this.type,required this.isWhite,required this.filePath,required this.suggestionMoves,required this.id});
}
class ChessBoard{
  List<ChessPices> pices;
  ChessBoard( this.pices);
}
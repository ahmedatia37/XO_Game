import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xo_game/cubit/game_state.dart';

class GameCubit extends Cubit<GameState>{
  GameCubit(): super(GameState(board: List.filled(9, ""), currentPlayer: "x",));
  void platMove(int index){
    if (state.board[index]==""&& state.winner ==null){
      final newBoard =List<String>.from(state.board);
      newBoard[index] =state.currentPlayer;
      final winner = _checkWinner(newBoard);
      emit(GameState(
          board:newBoard,
          currentPlayer: state.currentPlayer == "x" ? "o " :"x",
          winner:winner));

    }
  }
  void resetGame(){
    emit(GameState(board:List.filled(9, ""),
        currentPlayer:"x"));

  }
  String? _checkWinner(List<String> board) {
    final winningPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];
    for (var pattern in winningPatterns){
    final a = pattern[0];
    final b = pattern[1];
    final c = pattern[2];
    if (board[a] !=""&& board[a] == board[b] && board[a] == board[c]){
      return board[a];
    }
    }
    if (!board.contains("")) return "تعادل";
    return null;
  }
}
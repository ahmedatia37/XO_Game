class GameState {
  final List<String> board;
  final String currentPlayer;
  final String? winner;

  GameState({
    required this.board,
    required this.currentPlayer,
    this.winner,
  });
}

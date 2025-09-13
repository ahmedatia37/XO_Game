import 'package:flutter/material.dart';
import 'package:xo_game/cubit/game_state.dart';

class GameStatus extends StatelessWidget {
  final GameState state;

  const GameStatus({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      transitionBuilder: (child, animation) => ScaleTransition(
        scale: animation,
        child: child,
      ),
      child: Text(
        state.winner == null
            ? "الدور على: ${state.currentPlayer}"
            : state.winner == "تعادل 🤝"
            ? "تعادل 🤝"
            : "الفائز: ${state.winner} 🏆",
        key: ValueKey(state.winner ?? state.currentPlayer),
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: [
            Shadow(
              blurRadius: 12.0,
              color: Colors.black54,
              offset: Offset(2, 2),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

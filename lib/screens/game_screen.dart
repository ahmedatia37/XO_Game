import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:xo_game/cubit/game_cubit.dart';
import 'package:xo_game/cubit/game_state.dart';
import 'package:xo_game/widgets/game_board.dart';
import 'package:xo_game/widgets/game_status.dart';
import 'package:xo_game/widgets/reset_button.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text(
          "لعبة XO 🎮",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blueAccent,
        elevation: 6,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0f2027), Color(0xFF203a43), Color(0xFF2c5364)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: BlocBuilder<GameCubit, GameState>(
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GameStatus(state: state),
                  const SizedBox(height: 30),
                  GameBoard(state: state),
                  const SizedBox(height: 40),
                  const ResetButton(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

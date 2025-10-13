import 'package:flutter/material.dart';
import 'package:dice_dungeons_four/model/player_model.dart';
import 'package:dice_dungeons_four/screen/player_screen.dart';
import 'package:dice_dungeons_four/gradient_background.dart';

// This screen shows a list of players in a scrollable list.
// Each player card can be tapped to navigate to their detail screen.
class PlayerListScreen extends StatefulWidget {
  // Define a list of Player objects to display in the ListView.
  final List<Player> players;

  const PlayerListScreen({super.key, required this.players}); // Constructor takes the list

  @override
  State<PlayerListScreen> createState() {
    return _PlayerListScreenState();
  }
}

class _PlayerListScreenState extends State<PlayerListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Set background to transparent so our custom gradient can be shown underneath.
      backgroundColor: Colors.transparent,

      // Use our custom GradientBackground widget.
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header Text
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Dice and Dungeons!',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),
              ),

              // Expanded allows the ListView to take up the remaining vertical space.
              Expanded(
                child: ListView.builder(
                  itemCount: widget.players.length, // Number of items in the list
                  itemBuilder: (context, index) {
                    final player = widget.players[index];

                    return Card(
                      color: const Color.fromARGB(255, 165, 19, 112),
                      child: ListTile(
                        title: Text(
                          player.name,
                          style: const TextStyle(color: Colors.white),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PlayerScreen(player: player),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

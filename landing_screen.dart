import 'package:flutter/material.dart';
import 'package:dice_dungeons_four/screen/player_list_screen.dart'; // Imports the player list screen
import 'package:dice_dungeons_four/screen/dice_screen.dart'; // Imports the dice roller screen
import 'package:dice_dungeons_four/screen/create_player_screen.dart'; // Imports the create player form screen
import 'package:dice_dungeons_four/model/player_model.dart'; // Imports Player model
import 'package:dice_dungeons_four/gradient_background.dart'; // Imports reusable gradient background

// The LandingScreen is a stateful widget and serves as the app's home page.
class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  // Maintain a list of players locally (typed as Player list)
  List<Player> players = [];

  // This method handles navigation to the Player List screen
  void _goToPlayerList(BuildContext context) {
    Navigator.pop(context); // Close the drawer before navigating
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerListScreen(players: players), // Pass current player list
      ),
    );
  }

  // This method handles navigation to the Dice Roller screen
  void _goToDiceScreen(BuildContext context) {
    Navigator.pop(context); // Close the drawer before navigating
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const DiceScreen(),
      ),
    );
  }

  // This method handles navigation to the Create Player screen and captures the result
  Future<void> _goToCreatePlayerScreen(BuildContext context) async {
    Navigator.pop(context); // Close the drawer first
    final newPlayer = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreatePlayerScreen()),
    );

    // If a valid player was returned, update the player list
    if (newPlayer != null && newPlayer is Player) {
      setState(() {
        players.add(newPlayer);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Allows the gradient to show

      // Navigation drawer (side menu)
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 247, 42, 76), // Match app style
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 10),
          children: [
            const Text(
              'Dice and Dungeons!',
              style: TextStyle(color: Colors.white, fontSize: 24),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Player List option
            ListTile(
              leading: const Icon(Icons.group, color: Colors.white),
              title: const Text('Player List', style: TextStyle(color: Colors.white)),
              onTap: () => _goToPlayerList(context),
            ),

            // Dice Roller option
            ListTile(
              leading: const Icon(Icons.casino, color: Colors.white),
              title: const Text('Dice Roller', style: TextStyle(color: Colors.white)),
              onTap: () => _goToDiceScreen(context),
            ),

            // Create Player option
            ListTile(
              leading: const Icon(Icons.add, color: Colors.white),
              title: const Text('Create Player', style: TextStyle(color: Colors.white)),
              onTap: () => _goToCreatePlayerScreen(context),
            ),
          ],
        ),
      ),

      // Main landing screen content
      body: GradientBackground(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 60), // Spacer at the top

            const Text(
              'Dice and Dungeons!',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
              ),
            ),

            Row(
              children: [
                Builder(
                  builder: (context) {
                    return IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 60),

            const Text(
              'Swipe or tap top-left to open menu',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

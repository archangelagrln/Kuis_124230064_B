import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'package:template_quiz_mobile_si_b/models/game_model.dart';


class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String searchText = "";


  @override
  Widget build(BuildContext context) {
    final filteredGames = GameModel.gameList.where((game) =>
      game.gameName.toLowerCase().contains(searchText.toLowerCase()) ||
      game.gameDesc.toLowerCase().contains(searchText.toLowerCase())
    ).toList();

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Welcome",
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text("@${widget.username}",
                              style: const TextStyle(color: Colors.black)),
                               const SizedBox(height: 2),
                            const Text(
                              "Cari Game Apa?",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                        ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search game",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredGames.length,
                    itemBuilder: (context, index) {
                      final game = filteredGames[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        elevation: 5,
                        margin: const EdgeInsets.only(bottom: 28),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                                return DetailPage(game: game);
                              })
                            );
                          },
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20)),
                                child: Image.asset(
                                  game.gameImg,
                                  width: double.infinity,
                                  height: 220,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(game.gameName,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    Text(game.gamePublisher,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black54)),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        const Icon(Icons.thumb_up, size: 20, color: Colors.red),
                                        const SizedBox(width: 6),
                                        Text(game.totalLike.toString(),
                                          style: const TextStyle(fontSize: 15, color: Colors.black54)),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Text(game.gameDesc,
                                      maxLines: 4,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 15)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 16,
            right: 16,
            child: CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage('assets/images/avatar.png'),
            ),
          ),
        ],
      ),
    );
  }
}
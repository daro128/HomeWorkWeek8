import 'package:flutter/material.dart';
import 'data/jokes.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(
  MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: JokePage()
    ),
  ),
);

class JokePage extends StatefulWidget {
  const JokePage({super.key});
  @override
  State<StatefulWidget> createState() => _JokeState();
}

class _JokeState extends State<JokePage> {
  int? _favoriteIndex = 0;
  void setFavoritIndex(int index) {
    setState(() {
      if (_favoriteIndex == index) {
        _favoriteIndex = null;
      } else {
        _favoriteIndex = index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
          children: [
            for (int index = 0; index < jokes.length; index++)
              JokeCard(
                joke: jokes[index],
                isFavorite: _favoriteIndex == index,
                onFavorithClick: () => setFavoritIndex(index),
              ),
          ],
        ),
    );
  }
}

class JokeCard extends StatelessWidget {
  const JokeCard({super.key, required this.onFavorithClick, required this.joke, required this.isFavorite});
  final VoidCallback onFavorithClick;
  final Joke joke;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title,
                  style: TextStyle(
                    color: appColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text(joke.description),
              ],
            ),
          ),
          IconButton(
            onPressed: onFavorithClick,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

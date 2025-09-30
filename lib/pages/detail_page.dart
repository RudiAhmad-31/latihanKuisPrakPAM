import 'package:flutter/material.dart';
import 'package:navigation_p4/models/game_store.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final GameStore game;
  const DetailPage({super.key, required this.game});

Future<void> _launchUrl(String url) async {
  final Uri _url = Uri.parse(url);
  if (!await launchUrl(_url)) {
    throw Exception('Could not launch $_url');
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(game.name),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 200,
              child: PageView.builder(
                itemCount: game.imageUrls.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Image.network(
                      game.imageUrls[index],
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16),

            Text(
              game.name,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text("Release Date: ${game.releaseDate}"),
            Text("Price: ${game.price}",
                style: TextStyle(color: Colors.green, fontSize: 16)),
            SizedBox(height: 10),

            Wrap(
              spacing: 8,
              children: game.tags
                  .map((tag) => Chip(label: Text(tag)))
                  .toList(),
            ),
            SizedBox(height: 16),

            Text(
              "About",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(game.about),
            SizedBox(height: 16),

            Text(
              "Reviews",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text("Average: ${game.reviewAverage}"),
            Text("Count: ${game.reviewCount}"),
            SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  _launchUrl(game.linkStore);
                },
                child: Text("Link Steam"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

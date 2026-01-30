import 'package:flutter/material.dart';
import '../models/character.dart';

class DetailPage extends StatelessWidget {
  final Character character;

  const DetailPage({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(character.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300, // background fixed height
              color: const Color.fromARGB(255, 255, 250, 250),
              alignment: Alignment.center, // supaya gambar berada di tengah
              child: AspectRatio(
                aspectRatio: 1, // gambar persegi
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    12,
                  ), // optional rounded corners
                  child: Image.network(
                    character.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.broken_image,
                          size: 50,
                          color: Colors.grey[700],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: 16),
            Text(
              character.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            infoSection("Films", character.films),
            infoSection("TV Shows", character.tvShows),
            infoSection("Video Games", character.videoGames),
          ],
        ),
      ),
    );
  }

  Widget infoSection(String title, List<String> items) {
    if (items.isEmpty) return SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        SizedBox(height: 8),
        ...items.map((e) => Text("- $e")).toList(),
        SizedBox(height: 16),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:tugas12/models/character.dart';
import 'package:tugas12/pages/character_detail_page.dart';

class CharacterCard extends StatelessWidget {
  final Character character;

  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Image.network(
          character.imageUrl,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => SizedBox.shrink(),
        ),
        title: Text(character.name),
        subtitle: Text(
          character.films.isNotEmpty
              ? character.films.join(", ")
              : "No films available",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(character: character),
            ),
          );
        },
      ),
    );
  }
}

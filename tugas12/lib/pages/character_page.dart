import 'package:flutter/material.dart';
import 'package:tugas12/models/character.dart';
import 'package:tugas12/services/character_service.dart';
import 'package:tugas12/widgets/character_card.dart';

class CharacterPage extends StatefulWidget {
  const CharacterPage({super.key});

  @override
  State<CharacterPage> createState() => _CharacterPageState();
}

class _CharacterPageState extends State<CharacterPage> {
  final CharacterService characterService = CharacterService();

  bool isLoading = true;
  String errorMessage = "";

  List<Character> character = [];

  Future<void> getCharacter() async {
    try {
      character = await characterService.getCharacter();
    } catch (e) {
      errorMessage = 'Gagal mengambil data karakter';
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getCharacter();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (errorMessage.isNotEmpty) {
      return Scaffold(body: Center(child: Text(errorMessage)));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Disney Characters')),
      body: ListView.builder(
        itemCount: character.length,
        itemBuilder: (context, index) {
          return CharacterCard(character: character[index]);
        },
      ),
    );
  }
}

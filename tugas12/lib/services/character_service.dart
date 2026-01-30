import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tugas12/models/character.dart';

class CharacterService {
  static const String _baseUrl = "https://api.disneyapi.dev/character";

  Future<List<Character>> getCharacter({int page = 1}) async {
    final response = await http.get(Uri.parse("$_baseUrl?page=$page"));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List results = jsonData['data'];

      return results.map((e) => Character.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data character!");
    }
  }
}

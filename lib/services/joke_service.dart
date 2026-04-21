import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/joke_model.dart';
import 'translation_service.dart';

class JokeService {
  JokeService({
    http.Client? client,
    TranslationService? translationService,
  })  : _client = client ?? http.Client(),
        _translationService = translationService ?? TranslationService();

  final http.Client _client;
  final TranslationService _translationService;

  Future<JokeModel> fetchJoke() async {
    final url = Uri.parse(
      'https://v2.jokeapi.dev/joke/Any?type=single&safe-mode&lang=en',
    );

    final response =
        await _client.get(url).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Erro ao carregar a piada.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;

    if (data['error'] == true) {
      throw Exception(data['message'] ?? 'A API nao retornou uma piada.');
    }

    final joke = JokeModel.fromApi(data);
    final translatedTexts = await _translationService.translateTexts([
      joke.category,
      joke.text,
    ]);

    return JokeModel(
      id: joke.id,
      category: translatedTexts[0],
      text: translatedTexts[1],
    );
  }
}

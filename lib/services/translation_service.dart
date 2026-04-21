import 'dart:convert';
import 'package:http/http.dart' as http;

class TranslationService {
  TranslationService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<String>> translateTexts(List<String> texts) async {
    final translations = <String>[];

    for (final text in texts) {
      final url = Uri.https(
        'api.mymemory.translated.net',
        '/get',
        {
          'q': text,
          'langpair': 'en|pt-BR',
        },
      );

      final response =
          await _client.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Erro ao traduzir a piada.');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final responseStatus = data['responseStatus'];
      final responseData = data['responseData'] as Map<String, dynamic>?;
      final translatedText = responseData?['translatedText'] as String?;

      if (responseStatus != 200 ||
          translatedText == null ||
          translatedText.isEmpty) {
        throw Exception('A traducao nao foi retornada pela API.');
      }

      translations.add(translatedText);
    }

    return translations;
  }
}

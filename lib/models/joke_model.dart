class JokeModel {
  final String id;
  final String text;
  final String category;

  JokeModel({
    required this.id,
    required this.text,
    required this.category,
  });

  factory JokeModel.fromApi(Map<String, dynamic> json) {
    return JokeModel(
      id: json['id'].toString(),
      text: json['joke'] ?? 'Piada nao encontrada.',
      category: json['category'] ?? 'Sem categoria',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'category': category,
    };
  }

  factory JokeModel.fromMap(Map<String, dynamic> map) {
    return JokeModel(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      category: map['category'] ?? '',
    );
  }
}

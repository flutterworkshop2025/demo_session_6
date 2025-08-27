class Quote {
  final String content;
  final String author;

  Quote({required this.content, required this.author});

  factory Quote.fromJson(Map<String, dynamic> jsonData) {
    return Quote(content: jsonData['q'], author: jsonData['a']);
  }
}

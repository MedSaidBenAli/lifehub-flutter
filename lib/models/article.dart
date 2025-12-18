class Article {
  const Article({
    required this.id,
    required this.title,
    required this.body,
    required this.author,
  });

  final int id;
  final String title;
  final String body;
  final String author;

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] as int,
      title: (json['title'] as String).trim(),
      body: (json['body'] as String).trim(),
      author: 'Auteur #${json['userId']}',
    );
  }

  String get heroTag => 'article-$id';
}

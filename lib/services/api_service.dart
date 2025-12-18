import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/article.dart';

class ApiService {
  final _baseUrl =
      Uri.parse('https://api.dotcom-monitor.com/config_api_v1/tasks');

  Future<List<Article>> fetchArticles() async {
    final response = await http.get(_baseUrl);
    if (response.statusCode != 200) {
      throw Exception('Erreur API ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data.take(15).map((json) => Article.fromJson(json)).toList();
  }
}

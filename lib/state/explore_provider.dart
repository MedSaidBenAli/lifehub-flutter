import 'package:flutter/material.dart';

import '../models/article.dart';
import '../services/api_service.dart';

class ExploreProvider extends ChangeNotifier {
  ExploreProvider({required this.apiService});

  final ApiService apiService;
  List<Article> articles = [];
  bool loading = false;
  String? error;

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      articles = await apiService.fetchArticles();
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}

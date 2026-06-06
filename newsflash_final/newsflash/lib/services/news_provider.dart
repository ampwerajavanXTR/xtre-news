import 'package:flutter/material.dart';
import '../models/article.dart';
import 'news_service.dart';

class NewsProvider extends ChangeNotifier {
  final NewsService _service = NewsService();

  List<Article> _articles = [];
  List<Article> _searchResults = [];
  bool _isLoading = false;
  bool _isSearching = false;
  String _selectedCategory = 'all';
  String? _error;

  List<Article> get articles => _articles;
  List<Article> get searchResults => _searchResults;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String get selectedCategory => _selectedCategory;
  String? get error => _error;

  Future<void> loadNews({String? category}) async {
    _selectedCategory = category ?? _selectedCategory;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _articles = await _service.getArticles(
        category: _selectedCategory == 'all' ? null : _selectedCategory,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchNews(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      _isSearching = false;
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    try {
      _searchResults = await _service.searchArticles(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  void clearSearch() {
    _searchResults = [];
    notifyListeners();
  }
}

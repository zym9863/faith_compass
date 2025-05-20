import 'package:flutter/material.dart';
import '../models/content.dart';
import '../services/database_helper.dart';

class ContentProvider with ChangeNotifier {
  List<Content> _contents = [];
  List<Content> _favoriteContents = [];
  String? _currentFaithType;
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<Content> get contents => _contents;
  List<Content> get favoriteContents => _favoriteContents;
  String? get currentFaithType => _currentFaithType;

  ContentProvider() {
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await loadContents();
    await loadFavoriteContents();
  }

  Future<void> loadContents({String? faithType}) async {
    _currentFaithType = faithType ?? _currentFaithType;
    final allContents = await _dbHelper.getContents();
    if (_currentFaithType != null && _currentFaithType != 'all') {
      _contents = allContents.where((c) => c.faithType == _currentFaithType).toList();
    } else {
      _contents = allContents;
    }
    notifyListeners();
  }

  Future<void> toggleFavorite(String contentId) async {
    final contentIndex = _contents.indexWhere((c) => c.id == contentId);
    if (contentIndex != -1) {
      _contents[contentIndex].isFavorite = !_contents[contentIndex].isFavorite;
      await _dbHelper.updateContent(_contents[contentIndex]);
      
      final favContentIndex = _favoriteContents.indexWhere((c) => c.id == contentId);
      if (_contents[contentIndex].isFavorite) {
        if (favContentIndex == -1) {
          _favoriteContents.add(_contents[contentIndex]);
        }
      } else {
        if (favContentIndex != -1) {
          _favoriteContents.removeAt(favContentIndex);
        }
      }
      notifyListeners();
    }
  }

  Future<void> loadFavoriteContents() async {
    final allContents = await _dbHelper.getContents();
    _favoriteContents = allContents.where((c) => c.isFavorite).toList();
    notifyListeners();
  }

  List<Content> getFilteredContents(String query) {
    if (query.isEmpty) {
      return _contents;
    }
    return _contents.where((content) {
      return content.title.toLowerCase().contains(query.toLowerCase()) ||
             content.body.toLowerCase().contains(query.toLowerCase()) ||
             content.tags.any((tag) => tag.toLowerCase().contains(query.toLowerCase()));
    }).toList();
  }

  List<Content> getRelatedContents(Content currentContent) {
    return _contents.where((content) {
      return content.id != currentContent.id &&
             (content.contentType == currentContent.contentType ||
              content.tags.any((tag) => currentContent.tags.contains(tag))) &&
             content.faithType == currentContent.faithType;
    }).take(5).toList();
  }

  Content? getContentById(String id) {
    try {
      return _contents.firstWhere((content) => content.id == id);
    } catch (e) {
      return null;
    }
  }
}

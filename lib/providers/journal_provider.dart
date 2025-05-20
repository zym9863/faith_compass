import 'package:flutter/material.dart';
import '../models/journal.dart';
import '../services/database_helper.dart';

class JournalProvider with ChangeNotifier {
  List<Journal> _journals = [];
  String? _currentFaithType;
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<Journal> get journals => _journals;
  String? get currentFaithType => _currentFaithType;

  JournalProvider() {
    loadJournals();
  }

  Future<void> loadJournals({String? faithType}) async {
    _currentFaithType = faithType ?? _currentFaithType;
    final allJournals = await _dbHelper.getJournals();
    if (_currentFaithType != null && _currentFaithType != 'all') {
      _journals = allJournals.where((j) => j.faithType == _currentFaithType).toList();
    } else {
      _journals = allJournals;
    }
    notifyListeners();
  }

  Future<void> addJournal(Journal journal) async {
    await _dbHelper.insertJournal(journal);
    await loadJournals(faithType: _currentFaithType); // 重新加载以保持一致性
  }

  Future<void> updateJournal(Journal journal) async {
    await _dbHelper.updateJournal(journal);
    await loadJournals(faithType: _currentFaithType); // 重新加载以保持一致性
  }

  Future<void> deleteJournal(String id) async {
    await _dbHelper.deleteJournal(id);
    await loadJournals(faithType: _currentFaithType); // 重新加载以保持一致性
  }

  Journal? getJournalById(String id) {
    try {
      return _journals.firstWhere((journal) => journal.id == id);
    } catch (e) {
      return null;
    }
  }

  List<String> getReflectionPrompts(String type) {
    // 根据类型返回不同的反思问题
    if (type == 'daily') {
      return [
        '今天我学到了什么新的东西？',
        '我为哪些事情感到感恩？',
        '我今天面临了哪些挑战，以及我是如何应对的？',
        '我今天在信仰上有什么新的领悟或感受？',
      ];
    }
    return [];
  }
}

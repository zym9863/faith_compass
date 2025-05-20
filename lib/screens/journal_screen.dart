import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/journal_provider.dart';
import '../models/journal.dart';
import '../widgets/journal_card.dart'; // 确保这个文件存在

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  DateTime _selectedDate = DateTime.now();
  String _selectedMoodFilter = 'all';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final Map<String, String> _moodFilters = {
    'all': '全部心情',
    'happy': '开心',
    'peaceful': '平静',
    'neutral': '一般',
    'anxious': '焦虑',
    'sad': '难过',
  };

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<JournalProvider>(context, listen: false).loadJournals();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的日记'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _selectDate(context),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilterBar(),
          Expanded(child: _buildJournalList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/journal-detail');
        },
        child: const Icon(Icons.add),
        tooltip: '新建日记',
      ),
    );
  }

  Widget _buildFilterBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: '搜索日记...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              DropdownButton<String>(
                value: _selectedMoodFilter,
                icon: const Icon(Icons.arrow_downward),
                elevation: 16,
                style: TextStyle(color: Theme.of(context).primaryColor),
                underline: Container(
                  height: 2,
                  color: Theme.of(context).primaryColor,
                ),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedMoodFilter = newValue!;
                  });
                },
                items: _moodFilters.entries
                    .map<DropdownMenuItem<String>>((MapEntry<String, String> entry) {
                  return DropdownMenuItem<String>(
                    value: entry.key,
                    child: Text(entry.value),
                  );
                }).toList(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '当前日期: ${DateFormat.yMMMd().format(_selectedDate)}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildJournalList() {
    return Consumer<JournalProvider>(
      builder: (context, provider, child) {
        List<Journal> journals = provider.journals.where((journal) {
          final journalDate = journal.createDate;
          final isSameDate = journalDate.year == _selectedDate.year &&
                             journalDate.month == _selectedDate.month &&
                             journalDate.day == _selectedDate.day;
          
          final matchesMood = _selectedMoodFilter == 'all' || journal.mood == _selectedMoodFilter;
          
          final matchesSearch = _searchQuery.isEmpty ||
                                journal.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                                journal.content.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                                journal.tags.any((tag) => tag.toLowerCase().contains(_searchQuery.toLowerCase()));

          return isSameDate && matchesMood && matchesSearch;
        }).toList();

        if (journals.isEmpty) {
          return const Center(child: Text('今天还没有日记，快来写一篇吧！'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: journals.length,
          itemBuilder: (context, index) {
            final journal = journals[index];
            return JournalCard(journal: journal);
          },
        );
      },
    );
  }
}

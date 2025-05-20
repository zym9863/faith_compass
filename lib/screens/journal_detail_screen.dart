import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/journal.dart';
import '../providers/journal_provider.dart';
import '../providers/content_provider.dart';

class JournalDetailScreen extends StatefulWidget {
  final Journal? journal;
  final Map<String, dynamic>? args;

  const JournalDetailScreen({
    super.key,
    this.journal,
    this.args,
  });

  @override
  State<JournalDetailScreen> createState() => _JournalDetailScreenState();
}

class _JournalDetailScreenState extends State<JournalDetailScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _selectedMood = 'peaceful';
  final List<String> _selectedTags = [];
  final Map<String, String> _reflectionAnswers = {};

  @override
  void initState() {
    super.initState();
    if (widget.journal != null) {
      _titleController.text = widget.journal!.title;
      _contentController.text = widget.journal!.content;
      _selectedMood = widget.journal!.mood;
      _selectedTags.addAll(widget.journal!.tags);
      _reflectionAnswers.addAll(widget.journal!.reflectionAnswers);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.journal == null ? '新建日记' : '编辑日记'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveJournal,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildMoodSelector(),
              const SizedBox(height: 16),
              _buildTitleInput(),
              const SizedBox(height: 16),
              _buildContentInput(),
              const SizedBox(height: 24),
              _buildReflectionPrompts(),
              const SizedBox(height: 24),
              _buildTagSelector(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoodSelector() {
    final moods = {
      'happy': '开心',
      'peaceful': '平静',
      'neutral': '一般',
      'anxious': '焦虑',
      'sad': '难过',
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '今天的心情',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: moods.entries.map((entry) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMood = entry.key;
                    });
                  },
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _selectedMood == entry.key
                              ? Theme.of(context).primaryColor.withOpacity(0.1)
                              : null,
                        ),
                        child: Icon(
                          _getMoodIcon(entry.key),
                          color: _selectedMood == entry.key
                              ? Theme.of(context).primaryColor
                              : null,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(entry.value),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getMoodIcon(String mood) {
    switch (mood) {
      case 'happy':
        return Icons.sentiment_very_satisfied;
      case 'peaceful':
        return Icons.sentiment_satisfied;
      case 'neutral':
        return Icons.sentiment_neutral;
      case 'anxious':
        return Icons.sentiment_dissatisfied;
      case 'sad':
        return Icons.sentiment_very_dissatisfied;
      default:
        return Icons.mood;
    }
  }

  Widget _buildTitleInput() {
    return TextFormField(
      controller: _titleController,
      decoration: const InputDecoration(
        labelText: '标题',
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '请输入标题';
        }
        return null;
      },
    );
  }

  Widget _buildContentInput() {
    return TextFormField(
      controller: _contentController,
      maxLines: 8,
      decoration: const InputDecoration(
        labelText: '内容',
        border: OutlineInputBorder(),
        alignLabelWithHint: true,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '请输入内容';
        }
        return null;
      },
    );
  }

  Widget _buildReflectionPrompts() {
    return Consumer<JournalProvider>(
      builder: (context, provider, child) {
        final prompts = provider.getReflectionPrompts('daily');
        
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '反思提示',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ...prompts.map((prompt) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: TextFormField(
                      initialValue: _reflectionAnswers[prompt],
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: prompt,
                        border: const OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                      onChanged: (value) {
                        _reflectionAnswers[prompt] = value;
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTagSelector() {
    final commonTags = [
      '感恩', '成长', '挑战', '灵修', '祈祷',
      '冥想', '反思', '领悟', '疑惑', '突破'
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '标签',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: commonTags.map((tag) {
                final isSelected = _selectedTags.contains(tag);
                return FilterChip(
                  label: Text(tag),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedTags.add(tag);
                      } else {
                        _selectedTags.remove(tag);
                      }
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _saveJournal() async {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final journalProvider = context.read<JournalProvider>();
    final contentProvider = context.read<ContentProvider>();

    final journal = Journal(
      id: widget.journal?.id ?? DateTime.now().toIso8601String(),
      title: _titleController.text,
      content: _contentController.text,
      mood: _selectedMood,
      createDate: widget.journal?.createDate ?? now,
      modifiedDate: now,
      tags: _selectedTags,
      faithType: contentProvider.currentFaithType ?? '通用',  // 使用当前选中的信仰类型
      relatedContentId: widget.args?['relatedContentId'],
      reflectionPrompts: _reflectionAnswers.keys.toList(),
      reflectionAnswers: _reflectionAnswers,
    );

    if (widget.journal == null) {
      await journalProvider.addJournal(journal);
    } else {
      await journalProvider.updateJournal(journal);
    }

    // ignore: use_build_context_synchronously
    Navigator.pop(context);
  }
}

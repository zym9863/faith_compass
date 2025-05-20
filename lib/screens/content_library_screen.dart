import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/content_provider.dart';
import '../widgets/content_card.dart';

class ContentLibraryScreen extends StatefulWidget {
  const ContentLibraryScreen({super.key});

  @override
  State<ContentLibraryScreen> createState() => _ContentLibraryScreenState();
}

class _ContentLibraryScreenState extends State<ContentLibraryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, String>> _faithTypes = [
    {'id': 'all', 'name': '全部'},
    {'id': 'christianity', 'name': '基督教'},
    {'id': 'buddhism', 'name': '佛教'},
    {'id': 'islam', 'name': '伊斯兰教'},
    {'id': 'taoism', 'name': '道教'},
    {'id': 'other', 'name': '其他'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
    // 初始化时加载所有内容
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ContentProvider>(context, listen: false).loadContents(faithType: 'all');
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('内容库'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '推荐内容'),
            Tab(text: '我的收藏'),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildFilterAndSearch(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildRecommendedContentList(),
                _buildFavoriteContentList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterAndSearch() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _faithTypes.length,
              itemBuilder: (context, index) {
                final faith = _faithTypes[index];
                final provider = context.watch<ContentProvider>();
                final isSelected = provider.currentFaithType == faith['id'];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text(faith['name']!),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) {
                        provider.loadContents(faithType: faith['id']);
                      }
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: '搜索内容...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedContentList() {
    return Consumer<ContentProvider>(
      builder: (context, provider, child) {
        final contents = provider.getFilteredContents(_searchQuery);
        if (contents.isEmpty) {
          return const Center(child: Text('暂无内容'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: contents.length,
          itemBuilder: (context, index) {
            return ContentCard(content: contents[index]);
          },
        );
      },
    );
  }

  Widget _buildFavoriteContentList() {
    return Consumer<ContentProvider>(
      builder: (context, provider, child) {
        final favoriteContents = provider.favoriteContents.where((content) {
          return content.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                 content.body.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                 content.tags.any((tag) => tag.toLowerCase().contains(_searchQuery.toLowerCase()));
        }).toList();

        if (favoriteContents.isEmpty) {
          return const Center(child: Text('暂无收藏'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: favoriteContents.length,
          itemBuilder: (context, index) {
            return ContentCard(content: favoriteContents[index]);
          },
        );
      },
    );
  }
}

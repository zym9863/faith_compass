import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/content.dart';
import '../providers/content_provider.dart';

class ContentDetailScreen extends StatelessWidget {
  final Content? content;

  const ContentDetailScreen({
    super.key,
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    if (content == null) {
      return const Scaffold(
        body: Center(
          child: Text('内容不存在'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(content!.contentType),
        actions: [
          Consumer<ContentProvider>(
            builder: (context, provider, child) {
              return IconButton(
                icon: Icon(
                  content!.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: content!.isFavorite ? Colors.red : null,
                ),
                onPressed: () {
                  provider.toggleFavorite(content!.id);
                },
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: 实现分享功能
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContentHeader(),
            const SizedBox(height: 24),
            _buildContentBody(),
            const SizedBox(height: 24),
            _buildRelatedContent(context),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/journal-detail',
            arguments: {'relatedContentId': content!.id},
          );
        },
        child: const Icon(Icons.edit),
        tooltip: '写下感悟',
      ),
    );
  }

  Widget _buildContentHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          content!.title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.source, size: 16),
            const SizedBox(width: 4),
            Text(
              content!.source,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: content!.tags.map((tag) {
            return Chip(
              label: Text(tag),
              labelStyle: const TextStyle(fontSize: 12),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildContentBody() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              content!.body,
              style: const TextStyle(
                fontSize: 18,
                height: 1.6,
              ),
            ),
            if (content!.contentType == '经文') ...[
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              _buildScriptureGuide(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildScriptureGuide() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          '经文解读',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        Text(
          '1. 这段经文的背景是什么？\n'
          '2. 经文中的核心教导是什么？\n'
          '3. 这段经文如何应用到当今生活中？\n'
          '4. 你从这段经文中得到什么启发？',
          style: TextStyle(
            fontSize: 16,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildRelatedContent(BuildContext context) {
    return Consumer<ContentProvider>(
      builder: (context, provider, child) {
        final relatedContents = provider.getRelatedContents(content!);

        if (relatedContents.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '相关推荐',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: relatedContents.length,
                itemBuilder: (context, index) {
                  final content = relatedContents[index];
                  return SizedBox(
                    width: 200,
                    child: Card(
                      margin: const EdgeInsets.only(right: 16),
                      child: InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/content-detail',
                            arguments: content,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                content.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                content.body,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

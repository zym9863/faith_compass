import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../models/user.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  String _selectedFaithType = '';
  String _userName = '';
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      'title': '欢迎使用信仰罗盘',
      'description': '在这里，你可以记录信仰之旅的每一步，获得灵性的指引与成长。',
      'image': 'assets/images/welcome.png',
    },
    {
      'title': '每日启发',
      'description': '接收精选的经文、语录和文章，让心灵得到滋养和启迪。',
      'image': 'assets/images/daily.png',
    },
    {
      'title': '记录与反思',
      'description': '记录你的灵修心得、祈祷感悟，追踪你的信仰成长历程。',
      'image': 'assets/images/journal.png',
    },
  ];

  final List<Map<String, String>> _faithTypes = [
    {
      'type': 'christianity',
      'name': '基督教',
      'icon': '✝️',
    },
    {
      'type': 'buddhism',
      'name': '佛教',
      'icon': '☸️',
    },
    {
      'type': 'islam',
      'name': '伊斯兰教',
      'icon': '☪️',
    },
    {
      'type': 'taoism',
      'name': '道教',
      'icon': '☯️',
    },
    {
      'type': 'other',
      'name': '其他信仰',
      'icon': '🌟',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            children: [
              ..._onboardingData.map((data) => _buildFeaturePage(data)),
              _buildFaithTypePage(),
              _buildUserNamePage(),
            ],
          ),
          Positioned(
            bottom: 48,
            left: 0,
            right: 0,
            child: Column(
              children: [
                if (_currentPage < _onboardingData.length + 1) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _onboardingData.length + 1,
                      (index) => _buildDotIndicator(index),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ElevatedButton(
                    onPressed: _currentPage == _onboardingData.length + 1
                        ? _completeOnboarding
                        : () {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                    ),
                    child: Text(
                      _currentPage == _onboardingData.length + 1 ? '开始使用' : '下一步',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturePage(Map<String, String> data) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // TODO: 添加图片
          // Image.asset(
          //   data['image']!,
          //   height: 240,
          // ),
          const SizedBox(height: 48),
          Text(
            data['title']!,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            data['description']!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaithTypePage() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '选择你的信仰类型',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 32),
          ...List.generate(
            _faithTypes.length,
            (index) => _buildFaithTypeItem(_faithTypes[index]),
          ),
        ],
      ),
    );
  }

  Widget _buildFaithTypeItem(Map<String, String> faith) {
    final isSelected = _selectedFaithType == faith['type'];

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedFaithType = faith['type']!;
          });
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Text(
                faith['icon']!,
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(width: 16),
              Text(
                faith['name']!,
                style: const TextStyle(fontSize: 16),
              ),
              const Spacer(),
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: Theme.of(context).primaryColor,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserNamePage() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '告诉我们该如何称呼你',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 32),
          TextField(
            onChanged: (value) {
              setState(() {
                _userName = value;
              });
            },
            decoration: const InputDecoration(
              labelText: '你的名字',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDotIndicator(int index) {
    return Container(
      height: 8,
      width: 8,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _currentPage == index
            ? Theme.of(context).primaryColor
            : Colors.grey.withOpacity(0.5),
      ),
    );
  }

  void _completeOnboarding() async {
    if (_userName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请输入你的名字')),
      );
      return;
    }

    if (_selectedFaithType.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请选择你的信仰类型')),
      );
      return;
    }

    final user = User(
      id: DateTime.now().toString(),
      name: _userName,
      faithType: _selectedFaithType,
      preferences: {
        'daily_push': true,
        'journal_reminder': true,
      },
    );

    await context.read<UserProvider>().setUser(user);
    // ignore: use_build_context_synchronously
    Navigator.pushReplacementNamed(context, '/');
  }
}

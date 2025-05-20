import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../models/user.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('个人中心'),
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          final user = userProvider.currentUser;
          if (user == null) {
            return const Center(
              child: Text('请先登录'),
            );
          }
          return _buildUserProfile(context, user);
        },
      ),
    );
  }

  Widget _buildUserProfile(BuildContext context, User user) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildProfileHeader(user),
        const SizedBox(height: 24),
        _buildPreferencesSection(context),
        const SizedBox(height: 24),
        _buildStatisticsSection(context),
        const SizedBox(height: 24),
        _buildSettingsSection(context),
      ],
    );
  }

  Widget _buildProfileHeader(User user) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 16),
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              user.faithType,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreferencesSection(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              '内容偏好设置',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Consumer<UserProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  _buildPreferenceSwitch(
                    context,
                    '每日推送',
                    provider.hasPreference('daily_push'),
                    (value) => _updatePreference(context, 'daily_push', value),
                  ),
                  _buildPreferenceSwitch(
                    context,
                    '提醒写日记',
                    provider.hasPreference('journal_reminder'),
                    (value) => _updatePreference(context, 'journal_reminder', value),
                  ),
                  _buildPreferenceSwitch(
                    context,
                    '离线阅读',
                    provider.hasPreference('offline_reading'),
                    (value) => _updatePreference(context, 'offline_reading', value),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceSwitch(
    BuildContext context,
    String title,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      title: Text(title),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildStatisticsSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '学习统计',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('阅读天数', '30'),
                _buildStatItem('收藏内容', '15'),
                _buildStatItem('日记数量', '45'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('通知设置'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
          ListTile(
            leading: const Icon(Icons.cloud_download),
            title: const Text('离线内容管理'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: 实现离线内容管理
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('帮助与反馈'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: 实现帮助与反馈
            },
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text('退出登录'),
            onTap: () {
              _showLogoutDialog(context);
            },
          ),
        ],
      ),
    );
  }

  void _updatePreference(BuildContext context, String key, bool value) {
    final provider = context.read<UserProvider>();
    final currentPreferences = provider.currentUser?.preferences ?? {};
    final newPreferences = Map<String, bool>.from(currentPreferences);
    newPreferences[key] = value;
    provider.updatePreferences(newPreferences);
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认退出'),
        content: const Text('确定要退出登录吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              context.read<UserProvider>().logout();
              Navigator.pop(context);
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
      ),
      body: ListView(
        children: [
          _buildNotificationSection(context),
          const Divider(),
          _buildDataSection(context),
          const Divider(),
          _buildAboutSection(context),
        ],
      ),
    );
  }

  Widget _buildNotificationSection(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                '通知设置',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SwitchListTile(
              title: const Text('每日推送'),
              subtitle: const Text('接收每日信仰内容推送'),
              value: provider.hasPreference('daily_push'),
              onChanged: (value) => _updatePreference(context, 'daily_push', value),
            ),
            SwitchListTile(
              title: const Text('写日记提醒'),
              subtitle: const Text('每日提醒写日记和反思'),
              value: provider.hasPreference('journal_reminder'),
              onChanged: (value) => _updatePreference(context, 'journal_reminder', value),
            ),
            ListTile(
              title: const Text('提醒时间'),
              subtitle: const Text('设置每日提醒的时间'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showTimePickerDialog(context),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDataSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            '数据管理',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.cloud_upload),
          title: const Text('备份数据'),
          subtitle: const Text('将数据备份到云端'),
          onTap: () {
            // TODO: 实现数据备份功能
          },
        ),
        ListTile(
          leading: const Icon(Icons.cloud_download),
          title: const Text('恢复数据'),
          subtitle: const Text('从云端恢复数据'),
          onTap: () {
            // TODO: 实现数据恢复功能
          },
        ),
        ListTile(
          leading: const Icon(Icons.delete_outline),
          title: const Text('清除缓存'),
          subtitle: const Text('清除本地缓存数据'),
          onTap: () => _showClearCacheDialog(context),
        ),
      ],
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            '关于',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: const Text('版本信息'),
          subtitle: const Text('v1.0.0'),
        ),
        ListTile(
          leading: const Icon(Icons.description_outlined),
          title: const Text('用户协议'),
          onTap: () {
            // TODO: 显示用户协议
          },
        ),
        ListTile(
          leading: const Icon(Icons.privacy_tip_outlined),
          title: const Text('隐私政策'),
          onTap: () {
            // TODO: 显示隐私政策
          },
        ),
        ListTile(
          leading: const Icon(Icons.mail_outline),
          title: const Text('反馈建议'),
          onTap: () {
            // TODO: 实现反馈功能
          },
        ),
      ],
    );
  }

  void _updatePreference(BuildContext context, String key, bool value) {
    final provider = context.read<UserProvider>();
    final currentPreferences = provider.currentUser?.preferences ?? {};
    final newPreferences = Map<String, bool>.from(currentPreferences);
    newPreferences[key] = value;
    provider.updatePreferences(newPreferences);
  }

  void _showTimePickerDialog(BuildContext context) async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 20, minute: 0),
    );

    if (time != null) {
      // TODO: 保存提醒时间设置
    }
  }

  void _showClearCacheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('清除缓存'),
        content: const Text('确定要清除所有缓存数据吗？此操作不可恢复。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              // TODO: 实现清除缓存功能
              Navigator.pop(context);
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
}

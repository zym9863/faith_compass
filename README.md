# 信仰指南针 (Faith Compass)

[中文](README.md) | [English](README_EN.md)

一款帮助用户探索和深化信仰的 Flutter 应用程序。

## 项目概述

信仰指南针是一个个人信仰成长助手，旨在帮助用户通过每日推荐内容、反思日记和个性化体验来加深对信仰的理解和实践。应用支持多种信仰类型，提供丰富的内容库和反思工具。

## 主要功能

- **每日推荐**: 根据用户信仰类型提供每日灵感和推荐内容
- **内容库**: 浏览、搜索和收藏各类信仰内容
- **反思日记**: 记录个人反思、情绪和灵修体验
- **个人中心**: 管理用户信息和偏好设置

## 项目结构

```
lib/
├── main.dart              # 应用入口点
├── models/                # 数据模型
│   ├── content.dart       # 内容模型
│   ├── journal.dart       # 日记模型
│   └── user.dart          # 用户模型
├── providers/             # 状态管理
│   ├── content_provider.dart
│   ├── journal_provider.dart
│   └── user_provider.dart
├── routes/                # 路由管理
│   └── app_routes.dart
├── screens/               # 界面
│   ├── home_screen.dart
│   ├── content_library_screen.dart
│   ├── journal_screen.dart
│   ├── profile_screen.dart
│   └── ...
├── services/              # 服务
│   └── database_helper.dart
└── widgets/               # 可复用组件
    └── ...
```

## 技术栈

- Flutter SDK
- Provider (状态管理)
- SQLite (本地数据存储)
- Shared Preferences (用户设置)

## 安装与使用

### 前提条件

- Flutter SDK (^3.7.2)
- Dart SDK (^3.0.0)

### 安装步骤

1. 克隆仓库

2. 安装依赖
   ```
   flutter pub get
   ```

3. 运行应用
   ```
   flutter run
   ```

## 开发指南

如需了解 Flutter 开发的更多信息，请参考以下资源：

- [Flutter 官方文档](https://docs.flutter.dev/)
- [Lab: 编写你的第一个 Flutter 应用](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: 实用 Flutter 示例](https://docs.flutter.dev/cookbook)

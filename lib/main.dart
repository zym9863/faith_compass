import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'routes/app_routes.dart';
import 'providers/user_provider.dart';
import 'providers/content_provider.dart';
import 'providers/journal_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化 sqflite_ffi
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  final prefs = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserProvider(prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => ContentProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => JournalProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '信仰罗盘',
      theme: ThemeData(
        // 使用更和谐的配色方案
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5E72E4), // 更现代的主色调
          secondary: const Color(0xFFFFC857), // 温暖的次要色调
          tertiary: const Color(0xFF11CDEF), // 清新的第三色调
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        // 文字主题 - 使用更现代的字体
        textTheme: GoogleFonts.notoSansTextTheme(
          Theme.of(context).textTheme,
        ).copyWith(
          displayLarge: GoogleFonts.notoSans(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
          displayMedium: GoogleFonts.notoSans(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
          titleLarge: GoogleFonts.notoSans(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.15,
          ),
          bodyLarge: GoogleFonts.notoSans(
            fontSize: 16,
            letterSpacing: 0.5,
            height: 1.5,
          ),
        ),
        // 卡片主题 - 更精致的阴影和圆角
        cardTheme: CardThemeData(
          elevation: 3,
          shadowColor: Colors.black.withAlpha(26),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias, // 确保内容不超出圆角
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        ),
        // 输入框主题 - 更现代的外观
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF5E72E4), width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          hintStyle: TextStyle(color: Colors.grey.shade500),
        ),
        // 按钮主题 - 更现代的按钮样式
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            shadowColor: const Color(0xFF5E72E4).withAlpha(77),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        // AppBar主题 - 更现代的导航栏
        appBarTheme: AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF5E72E4),
          iconTheme: const IconThemeData(color: Color(0xFF5E72E4)),
          titleTextStyle: GoogleFonts.notoSans(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2D3748), // 深灰色文字
            letterSpacing: 0.15,
          ),
        ),
        // 底部导航栏主题 - 更精致的导航栏
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF5E72E4),
          unselectedItemColor: Colors.grey.shade600,
          selectedIconTheme: const IconThemeData(size: 24),
          unselectedIconTheme: const IconThemeData(size: 22),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          elevation: 8,
        ),
        // Chip主题 - 更现代的标签样式
        chipTheme: ChipThemeData(
          backgroundColor: Colors.grey.shade100,
          selectedColor: const Color(0xFF5E72E4).withAlpha(51),
          secondarySelectedColor: const Color(0xFF5E72E4),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          labelStyle: TextStyle(color: Colors.grey.shade800),
          secondaryLabelStyle: const TextStyle(color: Colors.white),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.grey.shade300),
          ),
        ),
        // 图标主题
        iconTheme: const IconThemeData(
          color: Color(0xFF5E72E4),
          size: 24,
        ),
        // 分隔线主题
        dividerTheme: DividerThemeData(
          color: Colors.grey.shade200,
          thickness: 1,
          space: 24,
        ),
      ),
      initialRoute: _determineInitialRoute(context),
      routes: AppRoutes.routes,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }

  String _determineInitialRoute(BuildContext context) {
    final userProvider = context.read<UserProvider>();
    return userProvider.isLoggedIn ? AppRoutes.home : AppRoutes.onboarding;
  }
}

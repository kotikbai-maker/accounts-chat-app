import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

void main() => runApp(const AccountsApp());

class AccountsApp extends StatelessWidget {
  const AccountsApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Аккаунты 💬',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(useMaterial3: true).copyWith(
          scaffoldBackgroundColor: const Color(0xFF0B1020),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF7C9CFF),
            brightness: Brightness.dark,
          ),
        ),
        home: const AppPage(),
      );
}

class AppPage extends StatelessWidget {
  const AppPage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
        body: SafeArea(
          child: InAppWebView(
            initialFile: 'assets/index.html',
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              allowsBackForwardNavigationGestures: true,
            ),
          ),
        ),
      );
}

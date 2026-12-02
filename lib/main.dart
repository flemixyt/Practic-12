import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PR 12',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF3F51B5), brightness: Brightness.light),
      darkTheme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF3F51B5), brightness: Brightness.dark),
      themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
      home: Block4Page(dark: _dark, onToggle: _toggle),
    );
  }

  void _toggle() {
    setState(() => _dark = !_dark);
  }
}

class Block4Page extends StatelessWidget {
  const Block4Page({super.key, required this.dark, required this.onToggle});

  final bool dark;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('ПР 12 — Блок 4: темы')),
      floatingActionButton: FloatingActionButton(
        onPressed: onToggle,
        child: Icon(dark ? Icons.light_mode : Icons.dark_mode),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Светлая и тёмная тема', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('Material 3: цвета берутся из colorScheme текущей темы.'),
          const SizedBox(height: 12),
          Container(
            height: 72,
            color: cs.primary,
            alignment: Alignment.center,
            child: Text('primary', style: TextStyle(color: cs.onPrimary, fontSize: 20)),
          ),
          const SizedBox(height: 8),
          Container(
            height: 72,
            color: cs.secondary,
            alignment: Alignment.center,
            child: Text('secondary', style: TextStyle(color: cs.onSecondary, fontSize: 20)),
          ),
          const SizedBox(height: 8),
          Container(
            height: 72,
            color: cs.error,
            alignment: Alignment.center,
            child: Text('error', style: TextStyle(color: cs.onError, fontSize: 20)),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onToggle, child: const Text('Переключить тему')),
          const SizedBox(height: 8),
          OutlinedButton(onPressed: onToggle, child: const Text('OutlinedButton')),
          const SizedBox(height: 8),
          TextButton(onPressed: onToggle, child: const Text('TextButton')),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: Icon(Icons.palette, color: cs.primary),
              title: const Text('Card и ListTile'),
              subtitle: const Text('Тоже перекрашиваются темой'),
            ),
          ),
          SwitchListTile(value: dark, onChanged: (_) => onToggle(), title: const Text('Тхмпоблоитьрять тему')),
        ],
      ),
    );
  }
}

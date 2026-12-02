import 'package:flutter/material.dart';

void main() => runApp(const Practic12App());

class Practic12App extends StatelessWidget {
  const Practic12App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Practic 12',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const AssetsScreen(),
    );
  }
}

class AssetsScreen extends StatelessWidget {
  const AssetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ПР 12 — Блок 1')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset('assets/images/1.0x/banner.png')),
          const Text('Баннер: плотности 1.0x/2.0x/3.0x'),
          const SizedBox(height: 12),
          const CircleAvatar(radius: 28, backgroundImage: AssetImage('assets/images/avatar.png')),
          const SizedBox(height: 12),
          Container(
            height: 48,
            decoration: const BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/images/pattern.png'), repeat: ImageRepeat.repeat),
            ),
            alignment: Alignment.center,
            child: const Text('pattern.png (повтор)'),
          ),
          const SizedBox(height: 12),
          const Text('Галерея (10 фото):'),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 10,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemBuilder: (_, i) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset('assets/images/gallery/photo_${i.toString().padLeft(2, '0')}.png', fit: BoxFit.cover),
            ),
          ),
        ],
      ),
    );
  }
}

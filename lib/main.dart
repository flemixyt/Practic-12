import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const PracticApp());

class PracticApp extends StatefulWidget {
  const PracticApp({super.key});
  @override
  State<PracticApp> createState() => _PracticAppState();
}

class _PracticAppState extends State<PracticApp> {
  ThemeMode _mode = ThemeMode.light;
  void toggle() => setState(() => _mode = _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light);
  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF5B6ABF);
    return MaterialApp(
      title: 'ПР 12',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: seed)),
      darkTheme: ThemeData(useMaterial3: true, brightness: Brightness.dark, colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark)),
      themeMode: _mode,
      home: HomePage(onToggleTheme: toggle),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(title: const Text('ПР 12 — ресурсы'), actions: [
          IconButton(tooltip: 'Светлая / тёмная тема', onPressed: onToggleTheme, icon: const Icon(Icons.brightness_6)),
        ]),
        bottomNavigationBar: const TabBar(tabs: [Tab(text: 'Блок 1'), Tab(text: 'Блок 2'), Tab(text: 'Блок 3'), Tab(text: 'Блок 4')]),
        body: TabBarView(children: [Block1(), Block2(), Block3(), Block4(onToggleTheme: onToggleTheme)]),
      ),
    );
  }
}
Widget _section(String t) => Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(t, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
    );

class Block1 extends StatefulWidget {
  const Block1({super.key});
  @override
  State<Block1> createState() => _Block1State();
}

class _Block1State extends State<Block1> {
  static final List<String> _gallery = List.generate(10, (i) => 'assets/gallery/${i + 1}.png');
  static final List<String> _pc = [
    'assets/images/banner.png', 'assets/images/avatar.png',
    'assets/images/pattern.png', 'assets/images/logo_light.png',
    'assets/images/logo_dark.png', 'assets/images/before.png',
    'assets/images/after.png', ..._gallery,
  ];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final p in _pc) {
        precacheImage(AssetImage(p), context).whenComplete(() => debugPrint('прекэшировано: $p'));
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 240,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Image.asset(dark ? 'assets/images/logo_dark.png' : 'assets/images/logo_light.png', fit: BoxFit.cover),
          ),
        ),
        SliverList(
          delegate: SliverChildListDelegate([
            _section('1. Баннер из трёх плотностей'),
            Image.asset('assets/images/banner.png', height: 140, fit: BoxFit.cover),
            _section('3. Плавное появление (перезагрузите страницу — увидите заглушку)'),
            Image.asset(
              'assets/images/banner.png',
              height: 160,
              fit: BoxFit.cover,
              frameBuilder: (c, child, frame, sync) {
                if (frame == null) {
                  return Container(height: 160, color: cs.secondaryContainer, alignment: Alignment.center, child: const Icon(Icons.downloading));
                }
                return AnimatedOpacity(opacity: 1.0, duration: const Duration(milliseconds: 700), child: child);
              },
            ),
            _section('4. Аватар с рамкой цвета темы'),
            Center(
              child: Container(
                width: 120, height: 120,
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: cs.primary, width: 4)),
                child: const CircleAvatar(radius: 56, backgroundImage: AssetImage('assets/images/avatar.png')),
              ),
            ),
            _section('5. Паттерн с повтором'),
            Container(
              height: 90,
              decoration: const BoxDecoration(image: DecorationImage(image: AssetImage('assets/images/pattern.png'), repeat: ImageRepeat.repeatX)),
            ),
            _section('7. Логотип светлой и тёмной темы'),
            Image.asset(dark ? 'assets/images/logo_dark.png' : 'assets/images/logo_light.png', height: 130, fit: BoxFit.cover),
            _section('9. Слайдер «до / после» — потяните ползунок'),
            const BeforeAfter(),
            _section('2. Галерея с кэшированием (cacheHeight: 150)'),
            SizedBox(
              height: 340,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 0.9),
                itemCount: _gallery.length,
                itemBuilder: (c, i) => ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(_gallery[i], fit: BoxFit.cover, cacheHeight: 150),
                ),
              ),
            ),
            _section('10. Прекэширование — лог в терминале'),
            const Text('Все ассеты прекэшированы при запуске: строки «прекэшировано: ...» смотрите в терминале flutter run.'),
            const SizedBox(height: 40),
          ]),
        ),
      ],
    );
  }
}
class BeforeAfter extends StatefulWidget {
  const BeforeAfter({super.key});
  @override
  State<BeforeAfter> createState() => _BeforeAfterState();
}

class _BeforeAfterState extends State<BeforeAfter> {
  double _pos = 0.5;
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: LayoutBuilder(
        builder: (c, box) {
          final w = box.maxWidth;
          void upd(DragUpdateDetails d) => setState(() => _pos = (d.localPosition.dx / w).clamp(0.0, 1.0));
          return GestureDetector(
            onHorizontalDragUpdate: upd,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/after.png', fit: BoxFit.cover),
                ClipRect(
                  child: Align(alignment: Alignment.centerLeft, widthFactor: _pos, child: SizedBox(width: w, child: Image.asset('assets/images/before.png', fit: BoxFit.cover, width: w))),
                ),
                Positioned(
                  left: (_pos * w - 12).clamp(0.0, w - 24),
                  top: 0, bottom: 0,
                  child: Center(child: Container(width: 24, height: 52, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary.withOpacity(0.85), borderRadius: BorderRadius.circular(12)))),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
class Block2 extends StatelessWidget {
  const Block2({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Блок 2: SVG и Lottie (задания 11-20)'));
  }
}

class Block3 extends StatelessWidget {
  const Block3({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Заголовок Oswald', style: GoogleFonts.oswald(fontSize: 32)),
        Text('Обычный текст Roboto', style: GoogleFonts.roboto(fontSize: 18)),
        Text('00:59:01', style: GoogleFonts.robotoMono(fontSize: 28, fontWeight: FontWeight.bold)),
        Text('Красивая Lobster', style: GoogleFonts.lobster(fontSize: 36, color: Colors.deepOrange)),
        Text('Цветные стили', style: GoogleFonts.roboto(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.green)),
      ],
    );
  }
}
class Block4 extends StatelessWidget {
  const Block4({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Светлая и тёмная тема', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Text('Material 3: цвета берутся из colorScheme текущей темы.'),
        const SizedBox(height: 16),
        Container(height: 56, color: cs.primary, alignment: Alignment.center, child: const Text('primary', style: TextStyle(color: Colors.white))),
        const SizedBox(height: 8),
        Container(height: 56, color: cs.secondary, alignment: Alignment.center, child: const Text('secondary', style: TextStyle(color: Colors.white))),
        const SizedBox(height: 8),
        Container(height: 56, color: cs.error, alignment: Alignment.center, child: const Text('error', style: TextStyle(color: Colors.white))),
        const SizedBox(height: 16),
        FilledButton(onPressed: () {}, child: const Text('FilledButton')),
        OutlinedButton(onPressed: () {}, child: const Text('OutlinedButton')),
        TextButton(onPressed: () {}, child: const Text('TextButton')),
        Card(child: ListTile(leading: const Icon(Icons.palette), title: const Text('Card и ListTile'), subtitle: const Text('Тоже перекрашиваются темой'))),
        const SizedBox(height: 16),
        Row(children: [const Text('Тёмная тема'), const Spacer(), Switch(value: dark, onChanged: (_) => onToggleTheme())]),
      ],
    );
  }
}

import 'dart:async';
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';

class AppIcons {
  static const _f = 'AppIcons';
  static const wallet = IconData(0xE900, fontFamily: _f);
  static const cart = IconData(0xE901, fontFamily: _f);
  static const heart = IconData(0xE902, fontFamily: _f);
  static const star = IconData(0xE903, fontFamily: _f);
  static const bell = IconData(0xE904, fontFamily: _f);
  static const bolt = IconData(0xE905, fontFamily: _f);
  static const check = IconData(0xE906, fontFamily: _f);
  static const arrow = IconData(0xE907, fontFamily: _f);
  static const chat = IconData(0xE908, fontFamily: _f);
  static const gift = IconData(0xE909, fontFamily: _f);
  static const all = [wallet, cart, heart, star, bell, bolt, check, arrow, chat, gift];
}

class Block3Screen extends StatefulWidget {
  const Block3Screen({super.key});
  @override
  State<Block3Screen> createState() => _B3State();
}

class _B3State extends State<Block3Screen> {
  int _left = 3541;
  double _scale = 1, _reader = 1;
  String _fam = 'ReaderSerif';
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _left = _left == 0 ? 3599 : _left - 1);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  String get _time {
    String p(int v) => v.toString().padLeft(2, '0');
    return '${p(_left ~/ 3600)}:${p(_left % 3600 ~/ 60)}:${p(_left % 60)}';
  }

  Widget card(String t, Widget c) => Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF23262F) : const Color(0xFFF3F3F7),
          borderRadius: BorderRadius.circular(14)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(t, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Center(child: c),
      ]));

  @override
  Widget build(BuildContext context) {
    final a = Theme.of(context).colorScheme.primary;
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        card('21. Масштаб шрифта (textScaler)', Column(children: [
          MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(_scale)),
              child: const Text('Текст растёт вместе с коэффициентом.',
                  style: TextStyle(fontSize: 17))),
          Slider(
              value: _scale, min: 0.5, max: 2, divisions: 15,
              label: _scale.toStringAsFixed(2),
              onChanged: (v) => setState(() => _scale = v)),
        ])),
        card('22. Монотаймер, табличные цифры', Text(_time,
            style: TextStyle(
                fontSize: 44, fontFamily: 'ReaderMono', color: a,
                fontFeatures: const [FontFeature.tabularFigures()]))),
        card('23. Буквица (Drop Cap)', SizedBox(
            width: 560,
            child: Text.rich(TextSpan(
                style: const TextStyle(fontSize: 16, height: 1.5),
                children: [
                  TextSpan(
                      text: 'О',
                      style: TextStyle(
                          fontSize: 68, height: 0.9, fontWeight: FontWeight.w700,
                          fontFamily: 'BrandDisplay', color: a)),
                  const TextSpan(
                      text: 'днажды в студёную зимнюю пору я вышел из лесу. '
                          'Первый снег ложился тихо, и буквица открывала статью.'),
                ])))),
        card('24. Свой шрифт иконок AppIcons', Wrap(
            spacing: 16, runSpacing: 12, alignment: WrapAlignment.center,
            children: [
              for (final i in AppIcons.all) Icon(i, size: 34, color: a),
            ])),
        card('25. Fallback на SC и AR', const Text(
            'Привет · Hello · こんにちは · مرحبا',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 20, fontFamily: 'ReaderSans',
                fontFamilyFallback: ['FallbackSC', 'FallbackAR']))),
        card('26. Градиент (ShaderMask)', ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (r) => const LinearGradient(colors: [
              Color(0xFF7B4DFF), Color(0xFFFF6BB3), Color(0xFFFFB74D)
            ]).createShader(r),
            child: const Text('ГРАДИЕНТ',
                style: TextStyle(
                    fontSize: 44, fontWeight: FontWeight.w800,
                    fontFamily: 'BrandDisplay', letterSpacing: 2)))),
        card('27. Трекинг 4.0', Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                    colors: [Color(0xFF1F2340), Color(0xFF3A2E5C)])),
            child: const Column(children: [
              Text('PREMIUM CARD',
                  style: TextStyle(fontSize: 20, letterSpacing: 4.0,
                      fontWeight: FontWeight.w600, color: Color(0xFFE8C877))),
              SizedBox(height: 8),
              Text('межбуквенный интервал 4.0',
                  style: TextStyle(fontSize: 13, letterSpacing: 4.0,
                      color: Colors.white70)),
            ]))),
        card('28. Шрифты по локалям', Column(children: const [
          Text('Привет, мир · Καλημέρα, κόσμε',
              style: TextStyle(fontFamily: 'ReaderSans', fontSize: 20)),
          SizedBox(height: 10),
          Text('Привет, мир · Καλημέρα, κόσμε',
              style: TextStyle(fontFamily: 'FontGR', fontSize: 20)),
        ])),
        card('29. Google Fonts локально', const Text('Unbounded',
            style: TextStyle(
                fontSize: 40, fontWeight: FontWeight.w700,
                fontFamily: 'BrandDisplay'))),
        card('30. Селектор гарнитур', Column(children: [
          Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center,
              children: [
                for (final e in const {
                  'Serif': 'ReaderSerif', 'Sans': 'ReaderSans',
                  'Mono': 'ReaderMono', 'Rounded': 'ReaderRounded',
                }.entries)
                  ChoiceChip(
                      label: Text(e.key), selected: _fam == e.value,
                      onSelected: (_) => setState(() => _fam = e.value)),
              ]),
          Slider(
              value: _reader, min: 0.8, max: 1.6, divisions: 8,
              label: _reader.toStringAsFixed(1),
              onChanged: (v) => setState(() => _reader = v)),
          Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF1B1E27) : Colors.white,
                  borderRadius: BorderRadius.circular(10)),
              child: MediaQuery(
                  data: MediaQuery.of(context)
                      .copyWith(textScaler: TextScaler.linear(_reader)),
                  child: Text(
                      'Гарнитура меняется на лету: Serif для строк, '
                      'Mono для кода, Rounded для детской полки.',
                      style: TextStyle(fontFamily: _fam, fontSize: 16, height: 1.5)))),
        ])),
      ],
    );
  }
}

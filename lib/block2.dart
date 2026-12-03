import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class Block2 extends StatefulWidget {
  const Block2({super.key});
  @override
  State<Block2> createState() => _Block2State();
}

class _Block2State extends State<Block2> with TickerProviderStateMixin {
  int tab = 0, status = 0;
  String dept = '';
  bool busy = false, conf = false;
  double fps = 0;
  int fr = 0;
  var t0 = DateTime.now();
  Color accent = const Color(0xFF5B6ABF);
  Color recolor = const Color(0xFFF5A623);
  String? chart;
  final Map<String, LottieComposition> comps = {};
  final PageController page = PageController();
  late final List<AnimationController> ob = List.generate(3,
      (i) => AnimationController(vsync: this, duration: const Duration(seconds: 1)));
  late final AnimationController loop = AnimationController(vsync: this,
      duration: const Duration(seconds: 2))..repeat();
  late final Ticker ticker = createTicker(tick);

  void tick(Duration d) {
    fr++;
    final n = DateTime.now();
    final ms = n.difference(t0).inMilliseconds;
    if (ms >= 1000) {
      fps = fr * 1000 / ms;
      fr = 0;
      t0 = n;
      debugPrint('FPS SVG-списка: ${fps.toStringAsFixed(1)}');
      if (mounted) setState(() {});
    }
  }

  Future<void> init() async {
    for (final n in const ['spin', 'move', 'done', 'onboard', 'lamp']) {
      final c = await AssetLottie('assets/lottie/$n.json').load();
      if (!mounted) return;
      setState(() => comps[n] = c);
    }
    final svg = await rootBundle.loadString('assets/icons/chart.svg');
    if (!mounted) return;
    setState(() => chart = svg);
  }

  @override
  void initState() {
    super.initState();
    ticker.start();
    init();
    page.addListener(() {
      if (!page.hasClients) return;
      final p = page.page ?? 0;
      for (var i = 0; i < 3; i++) {
        ob[i].value = (1 - ((p - i).abs())).clamp(0.0, 1.0).toDouble();
      }
    });
  }

  @override
  void dispose() {
    ticker.dispose();
    page.dispose();
    loop.dispose();
    for (final c in ob) {
      c.dispose();
    }
    super.dispose();
  }

  Color get boxC => Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF23262F) : const Color(0xFFF3F4F8);

  Widget sec(String t, Widget child, {double h = 220}) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: const EdgeInsets.only(top: 18, bottom: 8),
            child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
        Container(height: h, width: double.infinity,
            decoration: BoxDecoration(color: boxC, borderRadius: BorderRadius.circular(12)),
            child: ClipRRect(borderRadius: BorderRadius.circular(12), child: child)),
      ]);

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      ListView(padding: const EdgeInsets.all(16), children: [
        sec('11. Интерактивная карта зала (SVG)', _map(), h: 260),
        sec('12. Статус доставки (Lottie)', _delivery()),
        sec('13. Иконки навигации с микро-анимацией', _nav(), h: 130),
        sec('14. Конфетти при победе', _win()),
        sec('15. Смена цвета лампочки (ValueDelegate)', _recolorSec()),
        sec('16. SVG-инфографика с акцентом бренда', _chartSec(), h: 250),
        sec('17. Onboarding: Lottie + PageView', _onboard(), h: 250),
        sec('18. Бейджи: заблокированные — монохром', _badges(), h: 150),
        sec('19. Кнопка с Lottie-спиннером', _spinBtn(), h: 110),
        sec('20. FPS рендеринга SVG (лог в терминале)', _fpsSec(), h: 360),
      ]),
      if (conf)
        Positioned.fill(child: IgnorePointer(child: Lottie.asset(
            'assets/lottie/confetti.json', repeat: false,
            width: double.infinity, height: double.infinity, fit: BoxFit.cover))),
    ]);
  }

  Widget room(String label) => GestureDetector(
      onTap: () => setState(() => dept = label),
      child: AnimatedContainer(duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
              color: dept == label ? accent.withOpacity(0.3) : Colors.transparent,
              border: Border.all(color: dept == label ? accent : Colors.transparent, width: 2))));

  Widget _map() => LayoutBuilder(builder: (context, box) => Stack(children: [
        Positioned.fill(child: SvgPicture.asset('assets/icons/map.svg', fit: BoxFit.fill)),
        Positioned(left: box.maxWidth * 0.062, top: box.maxHeight * 0.10, width: box.maxWidth * 0.428,
            height: box.maxHeight * 0.384, child: room('Фрукты')),
        Positioned(left: box.maxWidth * 0.529, top: box.maxHeight * 0.10, width: box.maxWidth * 0.409,
            height: box.maxHeight * 0.384, child: room('Молочное')),
        Positioned(left: box.maxWidth * 0.062, top: box.maxHeight * 0.546, width: box.maxWidth * 0.428,
            height: box.maxHeight * 0.354, child: room('Бакалея')),
        Positioned(left: box.maxWidth * 0.529, top: box.maxHeight * 0.546, width: box.maxWidth * 0.409,
            height: box.maxHeight * 0.354, child: room('Касса')),
        Positioned(left: 12, top: 4, child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFF23262F) : Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.black26)),
            child: Text('Выбран: ${dept.isEmpty ? "—" : dept}',
                style: const TextStyle(fontSize: 12)))),
      ]));

  Widget _delivery() {
    const keys = ['spin', 'move', 'done'];
    const names = ['Готовится', 'Курьер в пути', 'Доставлен'];
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        for (var i = 0; i < 3; i++)
          Padding(padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ChoiceChip(label: Text(names[i]), selected: status == i,
                  onSelected: (_) => setState(() => status = i))),
      ]),
      Expanded(child: Center(child: comps[keys[status]] != null
          ? Lottie(composition: comps[keys[status]]!, controller: loop, width: 120)
          : const CircularProgressIndicator())),
    ]);
  }

  Widget _nav() {
    const names = ['Главная', 'Корзина', 'Профиль'];
    return Row(children: [
      for (var i = 0; i < 3; i++)
        Expanded(child: InkWell(onTap: () => setState(() => tab = i),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              SizedBox(height: 44, width: 44,
                  child: Lottie.asset('assets/lottie/nav_$i.json', repeat: tab == i,
                      key: ValueKey('nav$i-${tab == i}'))),
              Text(names[i], style: TextStyle(fontSize: 12,
                  color: tab == i ? accent : null,
                  fontWeight: tab == i ? FontWeight.bold : FontWeight.normal)),
            ]))),
    ]);
  }

  Widget _win() => Center(child: ElevatedButton(
      onPressed: () {
        setState(() => conf = true);
        Future.delayed(const Duration(seconds: 4),
            () { if (mounted) setState(() => conf = false); });
      },
      child: const Text('Победа!')));

  Widget _recolorSec() => Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Expanded(child: Center(child: comps['lamp'] != null
            ? Lottie(composition: comps['lamp']!, width: 110,
                delegates: LottieDelegates(values: [
                  ValueDelegate.color(const ['lamp', 'bulb', 'fill'], value: recolor)]))
            : const CircularProgressIndicator())),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (final c in const [Color(0xFFF5A623), Color(0xFFE53935), Color(0xFF43A047), Color(0xFF8E24AA)])
            GestureDetector(onTap: () => setState(() => recolor = c),
                child: Container(margin: const EdgeInsets.symmetric(horizontal: 6), width: 30, height: 30,
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle,
                        border: Border.all(color: recolor == c ? Colors.black54 : Colors.transparent, width: 3)))),
        ]),
        const SizedBox(height: 8),
      ]);

  Widget _chartSec() => Column(children: [
        Expanded(child: Padding(padding: const EdgeInsets.all(8),
            child: chart == null ? const Center(child: CircularProgressIndicator())
                : SvgPicture.string(chart!.replaceAll('#5B6ABF',
                    '#${accent.value.toRadixString(16).substring(2)}'), fit: BoxFit.contain))),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (final c in const [Color(0xFF5B6ABF), Color(0xFFE53935), Color(0xFF43A047), Color(0xFFF5A623), Color(0xFF8E24AA)])
            GestureDetector(onTap: () => setState(() => accent = c),
                child: Container(margin: const EdgeInsets.only(bottom: 8, left: 6, right: 6), width: 26, height: 26,
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle,
                        border: Border.all(color: accent == c ? Colors.black54 : Colors.transparent, width: 3)))),
        ]),
      ]);

  Widget _onboard() => comps['onboard'] == null
      ? const Center(child: CircularProgressIndicator())
      : PageView(scrollBehavior: const ScrollBehavior().copyWith(dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse}),controller: page, children: [
          for (var i = 0; i < 3; i++)
            Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Expanded(child: Center(child: Lottie(composition: comps['onboard']!, controller: ob[i], width: 180))),
              Text('Шаг ${i + 1} из 3', style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 12),
            ]),
        ]);

  static const grey = <double>[0.2126, 0.7152, 0.0722, 0, 0, 0.2126, 0.7152, 0.0722, 0, 0,
      0.2126, 0.7152, 0.0722, 0, 0, 0, 0, 0, 1, 0];

  Widget _badges() => Center(child: Wrap(alignment: WrapAlignment.center, spacing: 14, runSpacing: 10,
      children: [
        for (var i = 0; i < 6; i++)
          Column(mainAxisSize: MainAxisSize.min, children: [
            if (i < 3)
              SvgPicture.asset('assets/icons/badge${i + 1}.svg', width: 52)
            else
              Opacity(opacity: 0.45, child: ColorFiltered(colorFilter: const ColorFilter.matrix(grey),
                  child: SvgPicture.asset('assets/icons/badge${i + 1}.svg', width: 52))),
            Text('№${i + 1}', style: const TextStyle(fontSize: 11)),
          ]),
      ]));

  Widget _spinBtn() => Center(child: ElevatedButton(
      onPressed: busy ? null : () {
        setState(() => busy = true);
        Future.delayed(const Duration(seconds: 3),
            () { if (mounted) setState(() => busy = false); });
      },
      child: busy
          ? SizedBox(width: 26, height: 26, child: Lottie.asset('assets/lottie/spin.json'))
          : const Text('Подтвердить')));

  Widget _fpsSec() => Column(children: [
        Padding(padding: const EdgeInsets.only(top: 8),
            child: Text('FPS: ${fps.toStringAsFixed(0)}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
        const Text('строки «FPS SVG-списка» идут в терминал flutter run', style: TextStyle(fontSize: 11)),
        Expanded(child: ListView.builder(itemCount: 100, itemBuilder: (_, i) =>
            Padding(padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [for (var j = 0; j < 6; j++) SvgPicture.asset('assets/icons/complex${j + 1}.svg', width: 34)])))),
      ]);
}

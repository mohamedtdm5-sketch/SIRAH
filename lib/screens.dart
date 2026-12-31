import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'main.dart';
import 'themes.dart';

const sections = [
  ('sirah', 'السيرة النبوية', Icons.mosque),
  ('prophets', 'قصص الأنبياء', Icons.auto_stories),
  ('companions', 'الصحابة والصحابيات', Icons.groups),
  ('history', 'التاريخ الإسلامي', Icons.account_balance),
  ('library', 'المكتبة الإسلامية', Icons.local_library),
  ('quran', 'القرآن الكريم', Icons.menu_book),
  ('maps', 'الخرائط', Icons.map),
];

Duration motion(BuildContext c, int ms) =>
    MediaQuery.of(c).disableAnimations ? Duration.zero : Duration(milliseconds: ms);

class Appear extends StatelessWidget {
  const Appear({super.key, this.index = 0, required this.child});
  final int index;
  final Widget child;
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: motion(context, 300 + index * 70),
        curve: Curves.easeOutCubic,
        child: child,
        builder: (_, v, child) => Opacity(
            opacity: v, child: Transform.translate(offset: Offset(0, 24 * (1 - v)), child: child)),
      );
}

class Splash extends StatefulWidget {
  const Splash({super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late final c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
  bool started = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (started) return;
    started = true;
    if (MediaQuery.of(context).disableAnimations) c.duration = const Duration(milliseconds: 1);
    c.forward().whenComplete(() {
      if (mounted) context.go('/');
    });
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: FadeTransition(
            opacity: c,
            child: Text('سيرة\nSIRAH',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 64,
                    color: Theme.of(context).colorScheme.primary,
                    shadows: [Shadow(blurRadius: 32, color: Theme.of(context).colorScheme.primary)])),
          ),
        ),
      );
}

class Shell extends StatelessWidget {
  const Shell({super.key, required this.path, required this.child});
  final String path;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;
    final items = [
      ('/', 'الرئيسية', Icons.home),
      for (final s in sections) ('/section/${s.$1}', s.$2, s.$3),
      ('/settings', 'الإعدادات', Icons.settings),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('سيرة | SIRAH')),
      drawer: null,
      body: Row(children: [
        if (wide)
          SizedBox(
            width: 240,
            child: ListView(children: [
              for (final i in items)
                ListTile(
                    leading: Icon(i.$3),
                    title: Text(i.$2),
                    selected: path == i.$1,
                    onTap: () => context.go(i.$1)),
            ]),
          ),
        Expanded(child: child),
      ]),
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: path == '/settings' ? 1 : 0,
              onDestinationSelected: (i) => context.go(i == 0 ? '/' : '/settings'),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home), label: 'الرئيسية'),
                NavigationDestination(icon: Icon(Icons.settings), label: 'الإعدادات'),
              ],
            ),
    );
  }
}

class Home extends ConsumerWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = themes[ref.watch(settingsProvider).theme];
    return GridView.extent(
      maxCrossAxisExtent: 220,
      padding: const EdgeInsets.all(16),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: [
        for (final (i, s) in sections.indexed)
          Appear(
            index: i,
            child: Material(
              borderRadius: BorderRadius.circular(24),
              clipBehavior: Clip.antiAlias,
              child: Ink(
                decoration: BoxDecoration(
                    gradient: t.gradient, border: Border.all(color: t.primary)),
                child: InkWell(
                  onTap: () => context.go('/section/${s.$1}'),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Hero(tag: s.$1, child: Icon(s.$3, size: 56)),
                    const SizedBox(height: 8),
                    Text(s.$2, textAlign: TextAlign.center),
                  ]),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class SectionPage extends StatelessWidget {
  const SectionPage({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context) {
    final s = sections.firstWhere((e) => e.$1 == id, orElse: () => sections.first);
    return Center(
      child: Appear(
        key: ValueKey(id),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Hero(tag: s.$1, child: Icon(s.$3, size: 80)),
          Text(s.$2, style: Theme.of(context).textTheme.headlineMedium),
          const Padding(
              padding: EdgeInsets.all(16),
              child: Text('لم يُضف محتوى موثّق لهذا القسم بعد.', textAlign: TextAlign.center)),
          FilledButton(onPressed: () => context.go('/'), child: const Text('العودة للرئيسية')),
        ]),
      ),
    );
  }
}

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final n = ref.read(settingsProvider.notifier);
    return ListView(padding: const EdgeInsets.all(16), children: [
      for (final (i, t) in themes.indexed)
        ListTile(
          leading: CircleAvatar(backgroundColor: t.bg, child: CircleAvatar(radius: 10, backgroundColor: t.primary)),
          title: Text(t.name),
          trailing: s.theme == i ? const Icon(Icons.check) : null,
          onTap: () => n.update(theme: i),
        ),
      SwitchListTile(
          title: const Text('تقليل الحركة'),
          value: s.reduceMotion,
          onChanged: (v) => n.update(reduceMotion: v)),
      const ListTile(title: Text('حجم الخط')),
      Slider(value: s.fontScale, min: .8, max: 1.6, divisions: 8, onChanged: (v) => n.update(fontScale: v)),
    ]);
  }
}

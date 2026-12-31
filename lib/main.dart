import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens.dart';
import 'themes.dart';

final prefsProvider = Provider<SharedPreferences>((_) => throw UnimplementedError());

typedef Settings = ({int theme, bool reduceMotion, double fontScale});

class SettingsNotifier extends Notifier<Settings> {
  SharedPreferences get _p => ref.read(prefsProvider);
  @override
  Settings build() => (
        theme: (_p.getInt('theme') ?? 0).clamp(0, themes.length - 1),
        reduceMotion: _p.getBool('reduceMotion') ?? false,
        fontScale: _p.getDouble('fontScale') ?? 1.0,
      );
  void update({int? theme, bool? reduceMotion, double? fontScale}) {
    state = (
      theme: theme ?? state.theme,
      reduceMotion: reduceMotion ?? state.reduceMotion,
      fontScale: fontScale ?? state.fontScale,
    );
    _p.setInt('theme', state.theme);
    _p.setBool('reduceMotion', state.reduceMotion);
    _p.setDouble('fontScale', state.fontScale);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, Settings>(SettingsNotifier.new);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(ProviderScope(overrides: [prefsProvider.overrideWithValue(prefs)], child: const SirahApp()));
}

class SirahApp extends ConsumerStatefulWidget {
  const SirahApp({super.key});
  @override
  ConsumerState<SirahApp> createState() => _SirahAppState();
}

class _SirahAppState extends ConsumerState<SirahApp> {
  final router = GoRouter(initialLocation: '/splash', routes: [
    GoRoute(path: '/splash', builder: (_, __) => const Splash()),
    ShellRoute(builder: (_, s, child) => Shell(path: s.uri.path, child: child), routes: [
      GoRoute(path: '/', builder: (_, __) => const Home()),
      GoRoute(path: '/settings', builder: (_, __) => const SettingsPage()),
      GoRoute(path: '/section/:id', builder: (_, s) => SectionPage(id: s.pathParameters['id']!)),
    ]),
  ]);

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);
    return MaterialApp.router(
      title: 'سيرة | SIRAH',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: themes[s.theme].data,
      themeAnimationDuration: Duration(milliseconds: s.reduceMotion ? 0 : 400),
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(
            disableAnimations: mq.disableAnimations || s.reduceMotion,
            textScaler: TextScaler.linear(s.fontScale),
          ),
          child: child!,
        );
      },
    );
  }
}

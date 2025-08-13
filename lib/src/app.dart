import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:go_router/go_router.dart';
import 'features/home/presentation/pages/home_tab_page.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/library/presentation/pages/library_page.dart';
import 'features/browse/presentation/pages/browse_page.dart';
import 'features/more/presentation/pages/more_page.dart';
import 'features/anime/presentation/pages/anime_details_page.dart';
import 'features/manga/presentation/pages/manga_details_page.dart';
import 'features/reader/presentation/pages/reader_page.dart';
import 'features/player/presentation/pages/player_page.dart';
import 'core/theme/app_theme.dart';
import 'core/providers/theme_provider.dart';

class NeetoyomiApp extends ConsumerWidget {
  const NeetoyomiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final seedColor = ref.watch(seedColorProvider);

    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        return MaterialApp.router(
          title: 'NeetOyomi',
          debugShowCheckedModeBanner: false,
          themeMode: themeMode,
          theme: AppTheme.light(
            dynamicColorScheme: lightDynamic,
            seedColor: seedColor,
          ),
          darkTheme: AppTheme.dark(
            dynamicColorScheme: darkDynamic,
            seedColor: seedColor,
          ),
          routerConfig: _router,
        );
      },
    );
  }
}

final _router = GoRouter(
  initialLocation: '/home',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return HomePage(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => const HomeTabPage(),
        ),
        GoRoute(
          path: '/library',
          name: 'library',
          builder: (context, state) => const LibraryPage(),
        ),
        GoRoute(
          path: '/browse',
          name: 'browse',
          builder: (context, state) => const BrowsePage(),
        ),
        GoRoute(
          path: '/more',
          name: 'more',
          builder: (context, state) => const MorePage(),
        ),
      ],
    ),
    GoRoute(
      path: '/anime/:id',
      name: 'anime-details',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return AnimeDetailsPage(animeId: id);
      },
    ),
    GoRoute(
      path: '/manga/:id',
      name: 'manga-details',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return MangaDetailsPage(mangaId: id);
      },
    ),
    GoRoute(
      path: '/reader/:mangaId/:chapterId',
      name: 'reader',
      builder: (context, state) {
        final mangaId = int.parse(state.pathParameters['mangaId']!);
        final chapterId = int.parse(state.pathParameters['chapterId']!);
        return ReaderPage(
          mangaId: mangaId,
          chapterId: chapterId,
        );
      },
    ),
    GoRoute(
      path: '/player/:animeId/:episodeId',
      name: 'player',
      builder: (context, state) {
        final animeId = int.parse(state.pathParameters['animeId']!);
        final episodeId = int.parse(state.pathParameters['episodeId']!);
        return PlayerPage(
          animeId: animeId,
          episodeId: episodeId,
        );
      },
    ),
  ],
);

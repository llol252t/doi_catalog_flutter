import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../../features/article/domain/article_model.dart';
import '../../features/article/presentation/favorites/favorites_screen.dart';
import '../../features/article/presentation/view/article_detail_screen.dart';
import '../../features/article/presentation/view/article_list_screen.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          if (MediaQuery.sizeOf(context).width < 840) return child;
          return Row(
            children: [
              const Expanded(child: ArticleListScreen()),
              const VerticalDivider(width: 1),
              Expanded(child: ScaffoldMessenger(child: child)),
            ],
          );
        },
        routes: [
          GoRoute(
            path: '/',
            name: 'list',
            builder: (context, state) => MediaQuery.sizeOf(context).width >= 840
                ? Scaffold(
                    body: Center(
                      child: Text(AppLocalizations.of(context)!.selectArticle),
                    ),
                  )
                : const ArticleListScreen(),
            routes: [
              GoRoute(
                path: 'article',
                name: 'detail',
                builder: (context, state) {
                  final doi = state.uri.queryParameters['doi'] ?? '';
                  final preview = state.extra;
                  return ArticleDetailScreen(
                    key: ValueKey(doi),
                    doi: doi,
                    preview: preview is ArticleModel && preview.doi == doi
                        ? preview
                        : null,
                  );
                },
              ),
              GoRoute(
                path: 'favorites',
                name: 'favorites',
                builder: (context, state) => const FavoritesScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

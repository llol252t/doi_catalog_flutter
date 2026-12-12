import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/platform/export_result.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/article_model.dart';
import 'favorites_cubit.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton(this.article, {super.key});
  final ArticleModel article;
  @override
  Widget build(BuildContext context) {
    final active = context.select(
      (FavoritesCubit c) => c.state.any((a) => a.doi == article.doi),
    );
    final l = AppLocalizations.of(context)!;
    return IconButton(
      tooltip: active ? l.removeFavorite : l.addFavorite,
      icon: Icon(active ? Icons.star : Icons.star_border),
      onPressed: () async {
        try {
          await context.read<FavoritesCubit>().toggle(article);
        } catch (_) {
          if (context.mounted) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l.storageFailure)));
          }
        }
      },
    );
  }
}

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final items = context.watch<FavoritesCubit>().state;
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.favorites),
        actions: [
          IconButton(
            tooltip: l.exportFavorites,
            icon: const Icon(Icons.download),
            onPressed: () async {
              final result = await context.read<FavoritesCubit>().export();
              if (!context.mounted) return;
              final message = switch (result) {
                Saved(:final path) => '${l.savedFile} $path',
                Downloaded() => l.downloaded,
                UnsupportedExport() => l.unsupportedExport,
                FailedExport() => l.exportError,
              };
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(message)));
            },
          ),
        ],
      ),
      body: items.isEmpty
          ? Center(child: Text(l.emptyFavorites))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final a = items[index];
                return ListTile(
                  leading: const Icon(Icons.article_outlined),
                  title: Text(a.title.isEmpty ? a.doi : a.title),
                  subtitle: Text(a.journal),
                  trailing: FavoriteButton(a),
                  onTap: () => context.pushNamed(
                    'detail',
                    queryParameters: {'doi': a.doi},
                    extra: a,
                  ),
                );
              },
            ),
    );
  }
}

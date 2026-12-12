import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/article_model.dart';
import '../dto/stored_article_dto.dart';

abstract interface class ILocalArticleDataSource {
  Future<List<ArticleModel>?> readPage(String query, String? cursor);
  Future<void> savePage(String query, String? cursor, List<ArticleModel> items);
  Future<List<ArticleModel>> readFavorites();
  Future<void> saveFavorites(List<ArticleModel> items);
  Future<ArticleModel?> readDetail(String doi);
  Future<void> saveDetail(ArticleModel article);
}

class LocalArticleDataSource implements ILocalArticleDataSource {
  final _prefs = SharedPreferencesAsync();
  static const _favorites = 'articles.favorites.v1';
  String _page(String query, String? cursor) =>
      'articles.page.v1.${jsonEncode([query, cursor])}';
  String _detail(String doi) => 'articles.detail.v1.$doi';

  Future<List<ArticleModel>?> _read(String key) async {
    try {
      final raw = await _prefs.getString(key);
      if (raw == null) return null;
      return (jsonDecode(raw) as List)
          .map(
            (e) =>
                StoredArticleDto.fromJson(e as Map<String, dynamic>).toModel(),
          )
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> _write(String key, List<ArticleModel> items) => _prefs.setString(
    key,
    jsonEncode(items.map(StoredArticleDto.fromModel).toList()),
  );
  @override
  Future<List<ArticleModel>?> readPage(String query, String? cursor) =>
      _read(_page(query, cursor));
  @override
  Future<void> savePage(
    String query,
    String? cursor,
    List<ArticleModel> items,
  ) => _write(_page(query, cursor), items);
  @override
  Future<List<ArticleModel>> readFavorites() async =>
      await _read(_favorites) ?? [];
  @override
  Future<void> saveFavorites(List<ArticleModel> items) =>
      _write(_favorites, items);
  @override
  Future<ArticleModel?> readDetail(String doi) async =>
      (await _read(_detail(doi)))?.firstOrNull;
  @override
  Future<void> saveDetail(ArticleModel article) =>
      _write(_detail(article.doi), [article]);
}

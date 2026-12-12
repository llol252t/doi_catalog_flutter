import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/article_model.dart';
import '../dto/stored_article_dto.dart';

abstract interface class ILocalArticleDataSource {
  Future<List<ArticleModel>?> readCatalog();
  Future<void> saveCatalog(List<ArticleModel> items);
  Future<List<ArticleModel>> readFavorites();
  Future<void> saveFavorites(List<ArticleModel> items);
  Future<ArticleModel?> readDetail(String doi);
  Future<void> saveDetail(ArticleModel article);
}

class LocalArticleDataSource implements ILocalArticleDataSource {
  final _prefs = SharedPreferencesAsync();
  static const _favorites = 'articles.favorites.v1';
  static const _pagePrefix = 'articles.page.v1.';
  static const _catalog = '${_pagePrefix}["",null]';

  Future<void> removeLegacyPages() async {
    final keys = await _prefs.getKeys();
    final obsolete = keys
        .where((key) => key.startsWith(_pagePrefix) && key != _catalog)
        .toSet();
    if (obsolete.isNotEmpty) await _prefs.clear(allowList: obsolete);
  }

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
  Future<List<ArticleModel>?> readCatalog() => _read(_catalog);

  @override
  Future<void> saveCatalog(List<ArticleModel> items) => _write(_catalog, items);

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

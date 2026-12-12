import 'dart:convert';

import '../../../common/platform/export_result.dart';
import '../../../common/platform/file_export.dart';
import '../domain/article_model.dart';
import '../domain/i_favorites_repository.dart';
import 'data_sources/local_article_data_source.dart';
import 'dto/stored_article_dto.dart';

class FavoritesRepository implements IFavoritesRepository {
  FavoritesRepository(this.local);
  final ILocalArticleDataSource local;
  @override
  Future<List<ArticleModel>> read() => local.readFavorites();
  @override
  Future<void> save(List<ArticleModel> items) => local.saveFavorites(items);
  @override
  Future<ExportResult> export(List<ArticleModel> items) => exportFile(
    const JsonEncoder.withIndent('  ')
        .convert(items.map(StoredArticleDto.fromModel).toList()),
  );
}

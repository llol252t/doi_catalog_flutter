import '../../../common/network/load_exception.dart';
import '../domain/i_article_repository.dart';
import 'api/article_api.dart';
import 'data_sources/i_article_data_source.dart';
import 'data_sources/local_article_data_source.dart';
import 'mappers/article_mapper.dart';

class ArticleRepository implements IArticleRepository {
  ArticleRepository(this.remote, this.local);
  final IArticleDataSource remote;
  final ILocalArticleDataSource local;

  @override
  Future<ArticlePage> getArticles({String query = '', String? cursor}) async {
    try {
      final message = (await remote.getWorks(
        query: query,
        cursor: cursor,
      )).message;
      final articles = message.items.map((dto) => dto.toModel()).toList();
      final next = message.nextCursor;
      await local.savePage(query, cursor, articles);
      if (cursor != null) {
        final previous = await local.readPage(query, null) ?? [];
        final combined = {
          for (final a in [...previous, ...articles]) a.doi: a,
        };
        await local.savePage(query, null, combined.values.toList());
      }
      return (
        articles: articles,
        fromCache: false,
        nextCursor:
            articles.length >= ArticleApiClient.pageSize &&
                next != null &&
                next.isNotEmpty
            ? next
            : null,
      );
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final cached = await local.readPage(query, cursor);
      if (cached == null || cached.isEmpty) rethrow;
      return (articles: cached, fromCache: true, nextCursor: null);
    }
  }

  @override
  Future<ArticleDetail?> getArticleById(String doi) async {
    try {
      final article = (await remote.getWork(doi)).message.toModel();
      await local.saveDetail(article);
      return (article: article, fromCache: false);
    } on NotFoundException {
      return null;
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final saved =
          await local.readDetail(doi) ??
          (await local.readFavorites()).where((a) => a.doi == doi).firstOrNull;
      if (saved == null) rethrow;
      return (article: saved, fromCache: true);
    }
  }
}

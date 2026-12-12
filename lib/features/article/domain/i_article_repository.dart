import 'article_model.dart';

typedef ArticlePage = ({
  List<ArticleModel> articles,
  bool fromCache,
  String? nextCursor,
});

typedef ArticleDetail = ({ArticleModel article, bool fromCache});

abstract interface class IArticleRepository {
  Future<ArticlePage> getArticles({String query = '', String? cursor});
  Future<ArticleDetail?> getArticleById(String doi);
}

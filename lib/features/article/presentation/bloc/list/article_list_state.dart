import '../../../../../common/network/load_exception.dart';
import '../../../domain/article_model.dart';

sealed class ArticleListState {
  const ArticleListState({required this.query});

  final String query;
}

class ArticleListLoading extends ArticleListState {
  const ArticleListLoading({required super.query});
}

class ArticleListLoaded extends ArticleListState {
  final List<ArticleModel> articles;
  final String? nextCursor;
  final bool fromCache;
  final bool isLoadingMore;
  final LoadException? loadMoreError;

  const ArticleListLoaded(
    this.articles, {
    required super.query,
    this.nextCursor,
    this.fromCache = false,
    this.isLoadingMore = false,
    this.loadMoreError,
  });
}

class ArticleListNotFound extends ArticleListState {
  const ArticleListNotFound({required super.query});
}

final class ArticleListError extends ArticleListState {
  final LoadException exception;
  const ArticleListError(this.exception, {required super.query});
}

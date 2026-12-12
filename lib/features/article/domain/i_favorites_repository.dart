import '../../../common/platform/export_result.dart';
import 'article_model.dart';

abstract interface class IFavoritesRepository {
  Future<List<ArticleModel>> read();
  Future<void> save(List<ArticleModel> items);
  Future<ExportResult> export(List<ArticleModel> items);
}

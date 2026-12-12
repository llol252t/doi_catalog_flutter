import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/platform/export_result.dart';
import '../../domain/article_model.dart';
import '../../domain/i_favorites_repository.dart';

class FavoritesCubit extends Cubit<List<ArticleModel>> {
  FavoritesCubit(this.repository, List<ArticleModel> initial) : super(initial);
  final IFavoritesRepository repository;
  Future<void> _pending = Future.value();
  Future<void> toggle(ArticleModel article) {
    final operation = _pending.then((_) async {
      final next = [...state];
      if (next.any((a) => a.doi == article.doi)) {
        next.removeWhere((a) => a.doi == article.doi);
      } else {
        next.add(article);
      }
      await repository.save(next);
      emit(next);
    });
    _pending = operation.catchError((Object _) {});
    return operation;
  }

  Future<ExportResult> export() => repository.export(state);
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'common/navigation/app_router.dart';
import 'common/network/dio_client.dart';
import 'common/theme/app_theme.dart';
import 'common/theme/theme_cubit.dart';
import 'features/article/data/api/article_api.dart';
import 'features/article/data/article_repository.dart';
import 'features/article/data/data_sources/network_article_data_source.dart';
import 'features/article/domain/i_article_repository.dart';
import 'features/article/presentation/bloc/list/article_list_cubit.dart';
import 'l10n/app_localizations.dart';

import 'common/settings/settings_storage.dart';
import 'features/article/data/data_sources/local_article_data_source.dart';
import 'features/article/domain/article_model.dart';
import 'features/article/domain/i_favorites_repository.dart';
import 'features/article/presentation/favorites/favorites_cubit.dart';

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.settings,
    required this.local,
    required this.favorites,
    required this.initial,
  });
  final SettingsStorage settings;
  final ILocalArticleDataSource local;
  final IFavoritesRepository favorites;
  final List<ArticleModel> initial;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        RepositoryProvider<IArticleRepository>(
          create: (_) {
            final apiClient = ArticleApiClient(DioClient.create());
            final dataSource = NetworkArticleDataSource(apiClient);
            return ArticleRepository(dataSource, local);
          },
        ),

        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit(settings)),
        BlocProvider<LocaleCubit>(create: (_) => LocaleCubit(settings)),
        BlocProvider<FavoritesCubit>(
          create: (_) => FavoritesCubit(favorites, initial),
        ),

        BlocProvider<ArticleListCubit>(
          create: (context) =>
              ArticleListCubit(context.read<IArticleRepository>())..search(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            onGenerateTitle: (context) =>
                AppLocalizations.of(context)!.appTitle,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeMode,
            locale: context.watch<LocaleCubit>().state,
            routerConfig: AppRouter.router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          );
        },
      ),
    );
  }
}

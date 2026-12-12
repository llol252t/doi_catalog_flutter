import 'package:flutter/material.dart';

import 'app.dart';

import 'common/settings/settings_storage.dart';
import 'features/article/data/data_sources/local_article_data_source.dart';
import 'features/article/data/favorites_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStorage.open();
  final local = LocalArticleDataSource();
  await local.removeLegacyPages();
  final favorites = FavoritesRepository(local);

  runApp(
    MyApp(
      settings: settings,
      local: local,
      favorites: favorites,
      initial: await favorites.read(),
    ),
  );
}

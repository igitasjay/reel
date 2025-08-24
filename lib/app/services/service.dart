import 'package:flip/utils/providers/favorite.provider.dart';
import 'exports.service.dart';

class AppProviderservices {
  static final List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (_) => FavoritesProvider()),
  ];
}

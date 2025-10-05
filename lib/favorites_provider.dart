import 'package:flutter/material.dart';
import 'package:myapp/outfit_model.dart';

class FavoritesProvider with ChangeNotifier {
  final List<OutfitItem> _favorites = [];

  List<OutfitItem> get favorites => _favorites;

  bool isFavorite(OutfitItem item) {
    return _favorites.contains(item);
  }

  void toggleFavorite(OutfitItem item) {
    if (isFavorite(item)) {
      _favorites.remove(item);
    } else {
      _favorites.add(item);
    }
    notifyListeners();
  }
}

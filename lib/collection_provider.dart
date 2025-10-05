import 'package:flutter/material.dart';
import 'package:myapp/outfit_model.dart';

class CollectionProvider with ChangeNotifier {
  final List<Outfit> _collection = [];

  List<Outfit> get collection => _collection;

  bool isInCollection(Outfit outfit) {
    return _collection.contains(outfit);
  }

  void toggleCollection(Outfit outfit) {
    if (isInCollection(outfit)) {
      _collection.remove(outfit);
    } else {
      _collection.add(outfit);
    }
    notifyListeners();
  }
}

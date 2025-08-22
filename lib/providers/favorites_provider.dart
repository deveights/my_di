import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:my_di/models/model.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Model> _favorites = [];

  UnmodifiableListView<Model> get items => UnmodifiableListView(_favorites);

  void addFavorite(Model favorite) {
    _favorites.add(favorite);
    notifyListeners();
  }

  void removeFavorite(Model favorite) {
    _favorites.remove(favorite);
    notifyListeners();
  }
}

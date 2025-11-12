import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesCubit extends Cubit<List<String>> {
  FavoritesCubit() : super([]);

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList("favorites");
    if (saved != null) {
      emit(saved);
    }
  }

  Future<void> addFavorite(String word) async {
    final current = List<String>.from(state);
    if (!current.contains(word)) {
      current.add(word);
      emit(current);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList("favorites", current);
    }
  }
}
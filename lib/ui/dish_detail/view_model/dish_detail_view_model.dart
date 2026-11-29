import 'package:eatupb/data/repositories.dart';
import 'package:eatupb/domain/models.dart';
import 'package:material_ui/material_ui.dart';

class DishDetailViewModel extends ChangeNotifier {
  final Dish dish;
  final DishRepository _dishRepository;

  DishDetailViewModel({required this.dish, required this._dishRepository}) {
    _isFavorite = dish.isFavorite;
  }

  bool _isFavorite = false;
  bool get isFavorite => _isFavorite;

  bool get hasNutritionInfo {
    final n = dish.nutritionInfo;
    return n.energyKcal != null ||
        n.fatGrams != null ||
        n.carbsGrams != null ||
        n.proteinGrams != null;
  }

  Future<void> loadFavoriteStatus() async {
    final favorites = await _dishRepository.getFavorites();
    final updated = favorites.any((fav) => fav.uuid == dish.uuid);
    if (updated != _isFavorite) {
      _isFavorite = updated;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite() async {
    _isFavorite = !_isFavorite;
    notifyListeners();
    await _dishRepository.toggleFavorite(dish: dish);
  }
}

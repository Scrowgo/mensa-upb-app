import 'package:eatupb/core/enums.dart';
import 'package:eatupb/data/repositories.dart';
import 'package:eatupb/domain/models.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesViewModel extends ChangeNotifier {
  final DishRepository _dishRepository;

  FavoritesViewModel({required this._dishRepository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Mensa? _selectedMensa;
  Mensa? get selectedMensa => _selectedMensa;

  List<FavoriteDish> _allFavorites = const [];
  Map<String, String> _availableTodayByName = const {};

  final Map<DishCategory, bool> _expandedSections = {
    DishCategory.main: true,
    DishCategory.soup: true,
    DishCategory.side: true,
    DishCategory.dessert: true,
    DishCategory.other: true,
  };

  List<FavoriteDish> get filteredFavorites {
    if (_selectedMensa == null) {
      return List.unmodifiable(_allFavorites);
    }
    return _allFavorites
        .where((dish) => dish.mensa == _selectedMensa)
        .toList(growable: false);
  }

  List<FavoriteDish> favoritesByCategory(DishCategory category) {
    return filteredFavorites
        .where((dish) => dish.category == category)
        .toList(growable: false);
  }

  bool isSectionExpanded(DishCategory category) =>
      _expandedSections[category] ?? true;

  String? availableTodayMensa(FavoriteDish dish) =>
      _availableTodayByName[dish.name.trim().toLowerCase()];

  Future<void> loadFavorites() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final favoritesFuture = _dishRepository.getFavorites();
      final todayDishesFuture = _dishRepository.getDishes(
        startDate: today,
        endDate: today,
      );

      final favorites = await favoritesFuture;
      final todayDishes = await todayDishesFuture;

      _allFavorites = List.unmodifiable(favorites);
      _availableTodayByName = Map.unmodifiable({
        for (final dish in todayDishes)
          dish.name.trim().toLowerCase(): dish.mensa.displayName,
      });
    } catch (_) {
      _errorMessage = 'Fehler beim Laden der Favoriten';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshFavorites() => loadFavorites();

  void selectMensaFilter(Mensa? mensa) {
    if (_selectedMensa == mensa) return;
    _selectedMensa = mensa;
    notifyListeners();
  }

  void toggleSection(DishCategory category) {
    _expandedSections[category] = !isSectionExpanded(category);
    notifyListeners();
  }

  Future<void> unfavorite(FavoriteDish dish) async {
    _allFavorites = _allFavorites
        .where((item) => item.uuid != dish.uuid)
        .toList(growable: false);
    notifyListeners();

    await _dishRepository.toggleFavorite(dish: dish);
  }
}

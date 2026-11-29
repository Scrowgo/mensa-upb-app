import 'package:eatupb/core/enums.dart';
import 'package:eatupb/data/repositories.dart';
import 'package:eatupb/domain/models.dart';
import 'package:material_ui/material_ui.dart';

class MensaDiscoveryViewModel extends ChangeNotifier {
  final DishRepository _dishRepository;

  MensaDiscoveryViewModel({required this._dishRepository}) {
    _initWeekDays();
  }

  late final List<DateTime> _weekDays;
  List<DateTime> get weekDays => List.unmodifiable(_weekDays);

  int _selectedDayIndex = 0;
  int get selectedDayIndex => _selectedDayIndex;

  int _selectedMensaIndex = 0;
  int get selectedMensaIndex => _selectedMensaIndex;
  Mensa get selectedMensa => Mensa.values[_selectedMensaIndex];

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Cached in memory for smooth, synchronous page & mensa switching.
  // Key format: "${mensa.id}_${year}-${month}-${day}"
  final Map<String, List<Dish>> _dishesByMensaAndDay = {};
  final Set<String> _favoriteUuids = {};

  void _initWeekDays() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // Find Monday of the current week; on weekends jump to upcoming Monday.
    final monday = now.weekday > 5
        ? today.add(Duration(days: 8 - now.weekday))
        : today.subtract(Duration(days: now.weekday - 1));
    _weekDays = List.generate(5, (i) => monday.add(Duration(days: i)));

    final todayIndex = _weekDays.indexWhere(
      (d) => d.year == now.year && d.month == now.month && d.day == now.day,
    );
    _selectedDayIndex = todayIndex >= 0 ? todayIndex : 0;
  }

  String _dayKey(Mensa mensa, DateTime date) =>
      '${mensa.id}_${date.year}-${date.month}-${date.day}';

  Future<void> loadDishes({bool forceRefresh = false}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _dishRepository.updateDishes(forceRefresh: forceRefresh);
      final dishes = await _dishRepository.getDishes(
        startDate: _weekDays.first,
        endDate: _weekDays.last,
      );
      final favorites = await _dishRepository.getFavorites();

      _dishesByMensaAndDay.clear();
      for (final dish in dishes) {
        final key = _dayKey(dish.mensa, dish.date);
        _dishesByMensaAndDay.putIfAbsent(key, () => []).add(dish);
      }

      _favoriteUuids
        ..clear()
        ..addAll(favorites.map((f) => f.uuid));
    } catch (_) {
      _errorMessage = 'Fehler beim Laden der Daten';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshDishes() => loadDishes(forceRefresh: true);

  void selectDay(int index) {
    if (index < 0 || index >= _weekDays.length || index == _selectedDayIndex) {
      return;
    }
    _selectedDayIndex = index;
    notifyListeners();
  }

  void switchMensa(int direction) {
    final count = Mensa.values.length;
    _selectedMensaIndex = (_selectedMensaIndex + direction) % count;
    if (_selectedMensaIndex < 0) {
      _selectedMensaIndex += count;
    }
    notifyListeners();
  }

  List<Dish> dishesForDay(int dayIndex) {
    if (dayIndex < 0 || dayIndex >= _weekDays.length) return const [];
    final key = _dayKey(selectedMensa, _weekDays[dayIndex]);
    return _dishesByMensaAndDay[key] ?? const [];
  }

  List<Dish> dishesForDayByCategory(int dayIndex, DishCategory category) {
    return dishesForDay(dayIndex)
        .where((dish) => dish.category == category)
        .toList(growable: false);
  }

  bool isFavorite(Dish dish) => _favoriteUuids.contains(dish.uuid);

  Future<void> toggleFavorite(Dish dish) async {
    if (_favoriteUuids.contains(dish.uuid)) {
      _favoriteUuids.remove(dish.uuid);
    } else {
      _favoriteUuids.add(dish.uuid);
    }
    notifyListeners();

    await _dishRepository.toggleFavorite(dish: dish);
  }
}

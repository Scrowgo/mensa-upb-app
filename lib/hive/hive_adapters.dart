import 'package:hive_ce/hive_ce.dart';
import 'package:eatupb/core/enums.dart';
import 'package:eatupb/domain/models.dart';

@GenerateAdapters([
  AdapterSpec<Dish>(),
  AdapterSpec<FavoriteDish>(),
  AdapterSpec<DishTag>(),
  AdapterSpec<DishCategory>(),
  AdapterSpec<Mensa>(),
  AdapterSpec<NutritionInfo>(),
  AdapterSpec<Allergen>(),
  AdapterSpec<Additive>(),
])
part 'hive_adapters.g.dart';

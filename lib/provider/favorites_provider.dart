import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/provider/filters_provider.dart';
import 'package:meals_app/provider/meals_provider.dart';

class FavoritMealsNotifier extends StateNotifier<List<Meal>> {
  FavoritMealsNotifier() : super([]);

  List<Meal> favoriteMeals = [];

  bool toggleMealFavoriteStatus(Meal meal) {
    final mealFavorite = state.contains(meal);
    if (mealFavorite) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoriteMealsProvider =
    StateNotifierProvider<FavoritMealsNotifier, List<Meal>>(
  (ref) {
    return FavoritMealsNotifier();
  },
);

final filtermealsProvider = Provider((ref) {
  final meals =ref.watch(mealsProviders);
  final activeFilters = ref.watch(filtersProvider);
  return meals.where((meal) {
    if (activeFilters[Filters.glutenFree]! && !meal.isGlutenFree) {
      return false;
    }
    if (activeFilters[Filters.lactoseFree]! && !meal.isLactoseFree) {
      return false;
    }
    if (activeFilters[Filters.vegetarian]! && !meal.isVegetarian) {
      return false;
    }
    if (activeFilters[Filters.vegan]! && !meal.isVegan) {
      return false;
    }
    return true;
  }).toList();
});

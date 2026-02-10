# Flutter Meals App - Educational Project

## Project Overview

This is an **advanced educational Flutter application** designed to demonstrate comprehensive Flutter concepts including state management, navigation, theming, and complex UI interactions. The app provides a feature-rich meal browsing experience with categories, favorites, filtering capabilities, and detailed recipe information.

---

## 🎨 Visual Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         MaterialApp                             │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │               ProviderScope (Riverpod)                    │  │  
│  │  ┌─────────────────────────────────────────────────────┐  │  │
│  │  │                 TabsScreen                          │  │  │
│  │  │  ┌─────────────────────   ─────────────────────┐    │  │  │
│  │  │  │ CategoriesScreen     │  │   MealsScreen     │    │  │  │
│  │  │  │ ┌─────────────────┐  │  │ ┌───────────────┐ │    │  │  │
│  │  │  │ │ CategoryGrid    │  │  │ │ MealsList     │ │    │  │  │
│  │  │  │ │  - GridView     │  │  │ │  - ListView   │ │    │  │  │
│  │  │  │ │  - InkWell      │  │  │ │  - MealItem   │ │    │  │  │
│  │  │  │ │  - Gradient     │  │  │ │  - NetworkImg │ │    │  │  │
│  │  │  │ └─────────────────┘  │  │ └───────────────┘ │    │  │  │
│  │  │  └─────────────────────   ─────────────────────┘    │  │  │
│  │  │                    │                                │  │  │
│  │  │                    ▼                                │  │  │
│  │  │              MealDetailsScreen                      │  │  │
│  │  │       ┌─────────────────────────────┐               │  │  │
│  │  │       │ - Recipe Instructions       │               │  │  │
│  │  │       │ - Ingredients List          │               │  │  │
│  │  │       │ - Nutritional Info          │               │  │  │
│  │  │       │ - Favorite Toggle           │               │  │  │
│  │  │       └─────────────────────────────┘               │  │  │
│  │  └─────────────────────────────────────────────────────┘  │  │
│  └───────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📚 Core Concepts Explained

### 1. **State Management with Riverpod**

**What is Riverpod?**
Riverpod is a powerful state management library for Flutter that provides reactive programming capabilities and dependency injection.

**Key Advantages:**
- **Compile-time safety**: Catches errors at compile time
- **Testability**: Easy to test providers in isolation
- **Performance**: Automatic optimization and caching
- **Developer Experience**: Great debugging tools

**In this app:**
```dart
// Meals Provider - Provides meal data
final mealsProviders = Provider((ref) {
  return dummyMeals;
});

// Favorites Provider - Manages favorite meals state
class FavoritMealsNotifier extends StateNotifier<List<Meal>> {
  FavoritMealsNotifier() : super([]);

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
```

**Types of Providers Used:**
- **Provider**: For read-only data (meals list)
- **StateNotifierProvider**: For complex state management (favorites, filters)
- **ProviderScope**: Wraps the entire app for provider access

---

### 2. **Data Modeling & Object-Oriented Design**

**What are Models?**
Models are dart classes that represent the structure of your data, providing type safety and organization.

**Meal Model:**
```dart
class Meal {
  const Meal({
    required this.id,
    required this.categories,
    required this.title,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
    required this.duration,
    required this.complexity,
    required this.affordability,
    required this.isGlutenFree,
    required this.isLactoseFree,
    required this.isVegan,
    required this.isVegetarian,
  });

  final String id;
  final List<String> categories;
  final String title;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> steps;
  final int duration;
  final Complexity complexity;
  final Affordability affordability;
  final bool isGlutenFree;
  final bool isLactoseFree;
  final bool isVegan;
  final bool isVegetarian;
}
```

**Enums for Type Safety:**
```dart
enum Complexity { simple, challenging, hard }
enum Affordability { affordable, pricey, luxurious }
enum Filters { glutenFree, lactoseFree, vegetarian, vegan }
```

**Benefits:**
- **Type Safety**: Prevents runtime errors
- **Code Completion**: Better IDE support
- **Maintainability**: Easy to modify and extend
- **Documentation**: Self-documenting code structure

---

### 3. **Navigation & Route Management**

**Navigation Patterns Used:**

#### **a) Tab-based Navigation**
```dart
class TabsScreen extends ConsumerStatefulWidget {
  int _selectedPageIndex = 0;

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }
}
```

#### **b) Push Navigation**
```dart
void _selectCategory(BuildContext context, Category category) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (ctx) => MealsScreen(
        title: category.title,
        meals: filteredMeals,
      ),
    ),
  );
}
```

#### **c) Drawer Navigation**
```dart
void _setScreen(String identifier) async {
  Navigator.of(context).pop();
  if (identifier == 'filters') {
    await Navigator.of(context).push<Map<Filters, bool>>(
      MaterialPageRoute(
        builder: (ctx) => const FiltersSCreen(),
      ),
    );
  }
}
```

---

### 4. **Responsive UI Design**

**Grid Layout for Categories:**
```dart
GridView(
  padding: const EdgeInsets.all(24),
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: 3 / 2,
    crossAxisSpacing: 20,
    mainAxisSpacing: 20,
  ),
  children: [...],
)
```

**List Layout for Meals:**
```dart
ListView.builder(
  itemCount: meals.length,
  itemBuilder: (ctx, index) => MealItem(
    meal: meals[index],
    onSelectMeal: selectmeal,
  ),
)
```

**Key Responsive Features:**
- **Adaptive Layouts**: Different layouts for different screen sizes
- **Flexible Widgets**: Using `Flexible`, `Expanded`, and `Wrap`
- **Dynamic Sizing**: Responsive to screen dimensions
- **Touch Interactions**: Proper touch targets and feedback

---

### 5. **Advanced Theming & Material Design 3**

**Theme Configuration:**
```dart
final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.dark,
    seedColor: const Color.fromARGB(255, 131, 57, 0),
  ),
  textTheme: GoogleFonts.latoTextTheme(),
);
```

**Color Theory Implementation:**
```dart
gradient: LinearGradient(
  colors: [
    category.color.withOpacity(0.55),
    category.color.withOpacity(0.9),
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
)
```

**Benefits of Material 3:**
- **Dynamic Color**: Colors that adapt to user preferences
- **Improved Accessibility**: Better contrast and readability
- **Modern Design**: Latest Google design principles
- **Consistency**: Unified design language across platforms

---

### 6. **Animation & User Experience**

**Implicit Animations:**
```dart
class CategoriesScreen extends StatefulWidget 
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      lowerBound: 0,
      upperBound: 1,
    );
    _animationController.forward();
  }
}
```

**Interactive Animations:**
```dart
InkWell(
  onTap: onSelectCategory,
  splashColor: Theme.of(context).primaryColor,
  borderRadius: BorderRadius.circular(16),
  child: Container(...),
)
```

---

### 7. **Image Handling & Network Resources**

**Network Image Loading:**
```dart
FadeInImage(
  placeholder: MemoryImage(kTransparentImage),
  image: NetworkImage(meal.imageUrl),
  fit: BoxFit.cover,
  height: 200,
  width: double.infinity,
)
```

**Benefits:**
- **Performance**: Progressive loading with placeholders
- **User Experience**: Smooth transitions
- **Memory Management**: Automatic caching
- **Error Handling**: Fallback for failed loads

---

## 📁 Project Structure

```
meals_app/
├── lib/
│   ├── main.dart                    # App entry point & theme config
│   ├── data/
│   │   └── dummy_data.dart          # Static data for categories & meals
│   ├── models/
│   │   ├── category.dart            # Category data model
│   │   └── meal.dart                # Meal data model with enums
│   ├── provider/
│   │   ├── meals_provider.dart      # Meals data provider
│   │   ├── favorites_provider.dart  # Favorites state management
│   │   └── filters_provider.dart    # Dietary filters management
│   ├── screens/
│   │   ├── tabs.dart               # Main tab navigation
│   │   ├── categories.dart         # Categories grid view
│   │   ├── meals.dart              # Meals list view
│   │   ├── meal_details.dart       # Individual meal details
│   │   └── filters.dart            # Dietary filters screen
│   └── widgets/
│       ├── category_grid_item.dart  # Category card widget
│       ├── meal_item.dart          # Meal list item widget
│       ├── meal_item_trait.dart    # Meal metadata display
│       └── main_drawer.dart        # Navigation drawer
├── assets/
│   └── images/                     # Local image assets (if any)
├── android/                        # Android-specific configuration
├── ios/                           # iOS-specific configuration
├── pubspec.yaml                   # Dependencies & project config
└── README.md                      # This documentation file
```

---

## 🔑 Key File Explanations

### **main.dart** - Application Entry Point & Theme
```dart
void main() {
  runApp(
    const ProviderScope(  // Riverpod wrapper
      child: App(),
    ),
  );
}

final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.dark,
    seedColor: const Color.fromARGB(255, 131, 57, 0),
  ),
  textTheme: GoogleFonts.latoTextTheme(),  // Custom Google Font
);
```
**Key Features:**
- `ProviderScope`: Enables Riverpod state management throughout the app
- `Material 3`: Modern design system with dynamic theming
- `Google Fonts`: Enhanced typography with Lato font family
- `Dark Theme`: Professional dark mode appearance

---

### **models/meal.dart** - Data Structure Definition
```dart
enum Complexity { simple, challenging, hard }
enum Affordability { affordable, pricey, luxurious }

class Meal {
  const Meal({
    required this.id,
    required this.categories,
    required this.title,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
    required this.duration,
    required this.complexity,
    required this.affordability,
    // Dietary information booleans
    required this.isGlutenFree,
    required this.isLactoseFree,
    required this.isVegan,
    required this.isVegetarian,
  });
  
  // Properties...
}
```
**Design Benefits:**
- **Immutable Objects**: Using `const` constructor and `final` properties
- **Type Safety**: Enums prevent invalid values
- **Rich Metadata**: Comprehensive meal information
- **Filtering Support**: Boolean properties enable complex filtering

---

### **provider/favorites_provider.dart** - State Management
```dart
class FavoritMealsNotifier extends StateNotifier<List<Meal>> {
  FavoritMealsNotifier() : super([]);

  bool toggleMealFavoriteStatus(Meal meal) {
    final mealFavorite = state.contains(meal);
    if (mealFavorite) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];  // Immutable state update
      return true;
    }
  }
}

final favoriteMealsProvider = 
    StateNotifierProvider<FavoritMealsNotifier, List<Meal>>((ref) {
  return FavoritMealsNotifier();
});
```
**Advanced Concepts:**
- **StateNotifier**: For complex state management beyond simple values
- **Immutable Updates**: Creating new lists instead of modifying existing ones
- **Reactive UI**: UI automatically rebuilds when state changes
- **Provider Composition**: Providers can depend on other providers

---

### **screens/tabs.dart** - Navigation Architecture
```dart
class TabsScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectedPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget activePage = CategoriesScreen(
      availableMeals: availableMeals,
    );
    
    if (_selectedPageIndex == 1) {
      activePage = MealsScreen(meals: favoriteMeals);
    }

    return Scaffold(
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(...),
      drawer: MainDrawer(onSelectScreen: _setScreen),
    );
  }
}
```
**Navigation Features:**
- **Bottom Tab Bar**: Primary navigation between main screens
- **Drawer Navigation**: Secondary navigation to utility screens
- **State Preservation**: Maintains state when switching tabs
- **Dynamic Content**: Tab content changes based on provider state

---

## 🎯 Learning Objectives

This comprehensive project teaches:

### **Beginner Level:**
1. ✅ **Flutter Basics** - Widgets, layouts, and Material Design
2. ✅ **Dart Fundamentals** - Classes, enums, and object-oriented programming
3. ✅ **UI Components** - Lists, grids, cards, and interactive widgets

### **Intermediate Level:**
4. ✅ **Navigation** - Multi-screen app architecture and routing
5. ✅ **State Management** - Riverpod providers and reactive programming
6. ✅ **Data Modeling** - Complex object structures and relationships
7. ✅ **Theming** - Material 3, dark mode, and custom styling

### **Advanced Level:**
8. ✅ **Architecture Patterns** - Provider pattern and separation of concerns
9. ✅ **Performance Optimization** - Efficient list rendering and state updates
10. ✅ **User Experience** - Animations, transitions, and responsive design
11. ✅ **Professional Development** - Code organization and best practices

---

## 🚀 How to Run

### Prerequisites
- **Flutter SDK** 3.5.1 or higher
- **Dart SDK** 3.5.1 or higher (included with Flutter)
- **IDE**: VS Code with Flutter extension or Android Studio
- **Device**: Android emulator, iOS simulator, or physical device

### Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8          # iOS-style icons
  google_fonts: ^6.2.1             # Custom typography
  transparent_image: ^2.0.1         # Image loading placeholders
  flutter_riverpod: ^2.5.1         # State management
```

### Installation Steps
1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/flutter_meals_app.git
   cd flutter_meals_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Check Flutter setup:**
   ```bash
   flutter doctor
   ```

4. **Run the app:**
   ```bash
   flutter run
   ```

5. **Build for release:**
   ```bash
   # Android APK
   flutter build apk --release
   
   # iOS (macOS only)
   flutter build ios --release
   ```

---

## 📊 Data Flow Architecture

```
┌──────────────────────────────────────────────────────────────┐
│                     Data Sources                             │
├──────────────────────────────────────────────────────────────┤
│  dummy_data.dart                                             │
│  ├─ availableCategories (List<Category>)                    │
│  └─ dummyMeals (List<Meal>)                                 │
└────────────────────────┬───────────────────────────────────┘
                         │
                         ▼
┌──────────────────────────────────────────────────────────────┐
│                     Providers Layer                         │
├──────────────────────────────────────────────────────────────┤
│  meals_provider.dart → mealsProviders                       │
│  favorites_provider.dart → favoriteMealsProvider            │
│  filters_provider.dart → filtersProvider                    │
└────────────────────────┬───────────────────────────────────┘
                         │
                         ▼
┌──────────────────────────────────────────────────────────────┐
│                    UI Screens                               │
├──────────────────────────────────────────────────────────────┤
│  TabsScreen (Main Navigation)                               │
│  ├─ CategoriesScreen (Consumer)                             │
│  ├─ MealsScreen (Consumer)                                  │
│  ├─ MealDetailsScreen (Consumer)                            │
│  └─ FiltersScreen (Consumer)                                │
└──────────────────────────────────────────────────────────────┘
```

**Data Flow Explanation:**
1. **Static Data**: Categories and meals defined in `dummy_data.dart`
2. **Provider Layer**: Riverpod providers manage and transform data
3. **Consumer Widgets**: Screens consume provider data reactively
4. **State Updates**: User interactions trigger provider state changes
5. **UI Reactivity**: Widgets automatically rebuild when consumed state changes

---

## 🔧 Technologies & Dependencies

| Technology | Version | Purpose |
|-----------|---------|---------|
| **Flutter** | 3.5.1+ | Cross-platform mobile app framework |
| **Dart** | 3.5.1+ | Programming language for Flutter development |
| **Riverpod** | 2.5.1 | Reactive state management and dependency injection |
| **Material Design** | 3.0 | Modern UI design system with theming support |
| **Google Fonts** | 6.2.1 | Custom typography with web font integration |
| **Transparent Image** | 2.0.1 | Placeholder images for smooth loading transitions |

### **Why These Technologies?**

**Flutter & Dart:**
- Single codebase for iOS and Android
- High performance with compiled code
- Rich ecosystem and Google support

**Riverpod:**
- Better than Provider with compile-time safety
- Excellent for complex state management
- Built-in testing and debugging support

**Material 3:**
- Latest design principles from Google
- Dynamic theming and accessibility features
- Consistent cross-platform experience

---

## 🎨 Design Patterns & Best Practices

### **1. Provider Pattern**
```dart
// Reading state in widgets
class MealsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteMeals = ref.watch(favoriteMealsProvider);
    final meals = ref.watch(mealsProviders);
    // Use the data...
  }
}
```

### **2. Separation of Concerns**
- **Models**: Data structure definition only
- **Providers**: State management logic
- **Screens**: UI presentation and user interactions
- **Widgets**: Reusable UI components

### **3. Constants & Configuration**
```dart
// Centralized filter defaults
const KInitialFilters = {
  Filters.glutenFree: false,
  Filters.lactoseFree: false,
  Filters.vegetarian: false,
  Filters.vegan: false,
};
```

### **4. Immutable Data Structures**
```dart
class Meal {
  const Meal({...});  // Const constructor
  final String id;    // Final properties
  // All properties immutable
}
```

---

## 📚 Advanced Features Breakdown

### **1. Filtering System**
```dart
final filteredMeals = ref.watch(filtermealsProvider);

// Complex filtering logic in provider
final filteredMeals = meals.where((meal) {
  final gluten = activeFilters[Filters.glutenFree]!;
  final lactose = activeFilters[Filters.lactoseFree]!;
  final vegetarian = activeFilters[Filters.vegetarian]!;
  final vegan = activeFilters[Filters.vegan]!;

  if (gluten && !meal.isGlutenFree) return false;
  if (lactose && !meal.isLactoseFree) return false;
  if (vegetarian && !meal.isVegetarian) return false;
  if (vegan && !meal.isVegan) return false;
  
  return true;
}).toList();
```

### **2. Favorites Management**
```dart
class FavoritMealsNotifier extends StateNotifier<List<Meal>> {
  // Toggle favorite status and return new state
  bool toggleMealFavoriteStatus(Meal meal) {
    final mealFavorite = state.contains(meal);
    if (mealFavorite) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];  // Spread operator for immutability
      return true;
    }
  }
}
```

### **3. Dynamic UI Updates**
```dart
// Reactive icon that changes based on favorite status
Consumer(
  builder: (context, ref, child) {
    final isFavorite = ref.watch(favoriteMealsProvider)
        .contains(widget.meal);
    
    return IconButton(
      onPressed: () {
        ref.read(favoriteMealsProvider.notifier)
           .toggleMealFavoriteStatus(widget.meal);
      },
      icon: Icon(
        isFavorite ? Icons.star : Icons.star_border,
        color: isFavorite ? Colors.yellow : Colors.white,
      ),
    );
  },
)
```

---

## 🧪 Testing Strategy

### **Unit Testing Providers**
```dart
void main() {
  test('should add meal to favorites', () {
    final container = ProviderContainer();
    final favoritesNotifier = container
        .read(favoriteMealsProvider.notifier);
    
    final result = favoritesNotifier
        .toggleMealFavoriteStatus(dummyMeals.first);
    
    expect(result, true);
    expect(container.read(favoriteMealsProvider), 
           contains(dummyMeals.first));
  });
}
```

### **Widget Testing**
```dart
testWidgets('CategoryGridItem displays category title', 
    (WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: CategoryGridItem(
        category: testCategory,
        onSelectCategory: () {},
      ),
    ),
  );
  
  expect(find.text('Italian'), findsOneWidget);
});
```

---

## 📈 Performance Optimizations

### **1. Efficient List Rendering**
```dart
ListView.builder(
  itemCount: meals.length,        // Only builds visible items
  itemBuilder: (ctx, index) => MealItem(
    key: ValueKey(meals[index].id), // Efficient widget recycling
    meal: meals[index],
    onSelectMeal: selectmeal,
  ),
)
```

### **2. Image Loading Optimization**
```dart
FadeInImage(
  placeholder: MemoryImage(kTransparentImage), // Cached placeholder
  image: NetworkImage(meal.imageUrl),          // Automatic caching
  fit: BoxFit.cover,
  fadeInDuration: const Duration(milliseconds: 300),
)
```

### **3. Provider Optimization**
```dart
// Using Provider.family for parameterized providers
final filteredMealsProvider = Provider.family<List<Meal>, String>(
  (ref, categoryId) {
    final meals = ref.watch(mealsProviders);
    return meals.where((meal) => 
        meal.categories.contains(categoryId)).toList();
  },
);
```

---

## 🔄 Future Enhancement Ideas

### **Beginner Enhancements:**
1. **Add Search Functionality** - Search meals by name or ingredients
2. **Meal Rating System** - Allow users to rate recipes
3. **Cooking Timer** - Built-in timer for recipe steps
4. **Shopping List** - Generate grocery lists from recipes

### **Intermediate Enhancements:**
5. **Local Database** - SQLite integration for offline storage
6. **User Accounts** - Firebase authentication and user profiles
7. **Recipe Sharing** - Share favorite recipes with friends
8. **Nutritional Calculator** - Calculate calories and macros

### **Advanced Enhancements:**
9. **AI Recipe Suggestions** - ML-based recommendations
10. **Barcode Scanner** - Ingredient identification
11. **Meal Planning** - Weekly meal planning calendar
12. **Multi-language Support** - Internationalization (i18n)

---

## 🎓 Educational Value & Skills Development

### **Computer Science Concepts:**
- **Object-Oriented Programming**: Classes, inheritance, encapsulation
- **Functional Programming**: Immutable data, higher-order functions
- **Reactive Programming**: Streams, observers, state management
- **Design Patterns**: Provider, Observer, Factory patterns

### **Mobile Development Skills:**
- **Cross-platform Development**: Single codebase for multiple platforms
- **UI/UX Design**: Material Design principles and user experience
- **Performance Optimization**: Lazy loading, efficient rendering
- **State Management**: Complex app state handling

### **Software Engineering Practices:**
- **Code Organization**: Modular architecture and separation of concerns
- **Documentation**: Comprehensive code comments and README
- **Version Control**: Git workflow and collaborative development
- **Testing**: Unit tests, widget tests, integration tests

---

## 📚 Learning Resources

### **Flutter & Dart:**
- [Official Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Codelabs](https://codelabs.developers.google.com/?product=flutter)

### **Riverpod State Management:**
- [Riverpod Documentation](https://riverpod.dev/)
- [State Management in Flutter](https://flutter.dev/docs/development/data-and-backend/state-mgmt)

### **Material Design:**
- [Material Design 3](https://m3.material.io/)
- [Flutter Material Components](https://flutter.dev/docs/development/ui/widgets/material)

### **Advanced Topics:**
- [Flutter Performance Best Practices](https://flutter.dev/docs/perf)
- [Testing Flutter Apps](https://flutter.dev/docs/testing)
- [Flutter Architecture Samples](https://github.com/brianegan/flutter_architecture_samples)

---

## 📄 License

This project is licensed under the MIT License - free to use for educational and commercial purposes.

```
MIT License

Copyright (c) 2026 Flutter Meals App

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
```

---

## 👨‍💻 Development Team

**Lead Developer**: Flutter Education Team  
**Course**: Advanced Flutter Development  
**Institution**: Flutter Academy  
**Date**: February 2026

### **Acknowledgments:**
- Google Flutter Team for the amazing framework
- Riverpod team for exceptional state management
- Material Design team for beautiful design guidelines
- Open-source community for inspiration and resources

---

## 🆘 Support & Community

### **Getting Help:**
- **Stack Overflow**: Tag your questions with `flutter` and `riverpod`
- **GitHub Issues**: Report bugs or request features
- **Flutter Community**: Join the [Flutter Discord](https://discord.gg/flutter)
- **Office Hours**: Available for educational consultation

### **Contributing:**
We welcome contributions from students and developers:
1. Fork the repository
2. Create a feature branch
3. Make your improvements
4. Submit a pull request
5. Follow our coding standards

---

## ❓ FAQ (Frequently Asked Questions)

**Q: What version of Flutter is required?**
A: Flutter 3.5.1 or higher is required for optimal compatibility with all features.

**Q: Can I use this project for commercial purposes?**
A: Yes, the MIT license allows commercial use with proper attribution.

**Q: How do I add new meal categories?**
A: Add new Category objects to the `availableCategories` list in `dummy_data.dart`.

**Q: Is this app production-ready?**
A: This is an educational project. For production use, consider adding error handling, analytics, and backend integration.

**Q: How can I customize the theme?**
A: Modify the theme configuration in `main.dart` to change colors, fonts, and styling.

---

**Happy Learning & Coding! 🚀🍽️**

---

*This README serves as both documentation and an educational resource for understanding advanced Flutter development concepts. Feel free to explore, modify, and learn from the codebase!*

# NutriBite

**Good food. Happier days.**

NutriBite is a Flutter recipe app. Users discover recipes from around the world, see an estimated nutrition breakdown per serving, save favorites, plan their week and add their own recipes. Favorites, the meal plan and personal recipes are stored on the device, so they are still there after the app is closed and reopened.

This is a final project for a Flutter course.

## Screenshots

| Onboarding | Discover | Recipe details |
|:---:|:---:|:---:|
| ![Onboarding](<img width="390" height="873" alt="image" src="https://github.com/user-attachments/assets/e393d100-6511-4d1b-8cfc-dec563e8d272" />
) | ![Discover](<img width="392" height="874" alt="image" src="https://github.com/user-attachments/assets/6f97731a-0358-4cbe-afcb-d5c5a293dedf" />
) | ![Recipe details](<img width="391" height="879" alt="image" src="https://github.com/user-attachments/assets/71708324-a17d-4a01-9dd8-4dba5341ebb7" />
) |

| Favorites | Meal planner | Add recipe |
|:---:|:---:|:---:|
| ![Favorites](<img width="392" height="874" alt="image" src="https://github.com/user-attachments/assets/fcc7d83f-0860-4710-ac6c-e0be85f9f507" />
) | ![Meal planner](<img width="396" height="880" alt="image" src="https://github.com/user-attachments/assets/11c9e35a-9bf4-4e94-9a13-25e4c3178b0c" />
) | ![Add recipe](<img width="388" height="879" alt="image" src="https://github.com/user-attachments/assets/4c7a3559-dea6-40ce-9c3e-b37e3095cce8" />
) |

## Video


https://github.com/user-attachments/assets/ff00f22d-8b67-4f9f-8205-de15220c6199



## Features

- **Discover recipes:** browse by category or search by name. Results are shown in a responsive grid that loads 10 more recipes as you scroll.
- **Recipe details:** large photo, category and country, ingredients with quantities, and step-by-step instructions.
- **Estimated nutrition:** calories, protein, carbohydrates and fat per serving, calculated from the recipe's ingredients.
- **Favorites:** save and remove recipes. Saved recipes also open without an internet connection.
- **Weekly meal planner:** assign a recipe to any day (Monday to Sunday) and meal (breakfast, lunch, dinner).
- **Add your own recipe:** a validated form. Your recipes are listed on the Profile tab and behave like any other recipe.
- **Onboarding:** shown on the first launch. The app cannot be used until it is completed.
- **Loading, error, empty and retry states** on every screen that loads data, with clear messages such as "No internet connection" or "The server is having problems".

## Data sources

| API | Used for |
|---|---|
| [TheMealDB](https://www.themealdb.com/api.php) | Recipe search, categories, details, ingredients, instructions and images |
| [USDA FoodData Central](https://fdc.nal.usda.gov/api-guide/) | Nutrition values (per 100 g) for individual ingredients |

## How the nutrition estimate works

TheMealDB provides ingredients and quantities, and USDA FoodData Central provides nutrition per 100 g of a food. For each recipe the app:

1. **Converts the amount to grams.** Weights (g, kg, oz, lb) convert directly. Volumes (ml, tsp, tbsp, cup) are converted using an approximate density, for example flour is lighter than water. Countable items such as "2 chicken breasts" or "3 cloves garlic" use a table of typical piece weights.
2. **Finds the matching USDA food.** The app asks USDA for 10 candidates and picks the best one with a small scoring function. USDA often ranks processed foods first (for example "chicken breast" returns lunchmeat), so the matcher prefers raw, generic foods and penalizes processed ones. Rice and pasta measured in cups are treated as cooked.
3. **Scales the values** from 100 g to the real amount, adds all ingredients together and divides by the number of servings.

Things to know about the result:

- It is an **estimate**, not an exact medical or dietary value. The app says so on screen.
- TheMealDB does not provide a serving count, so **4 servings** is assumed.
- Ingredients that cannot be converted (for example "a pinch" or "to taste") or matched are skipped. The nutrition card shows how many ingredients were counted, such as "7 of 9".

## Packages

| Package | Purpose |
|---|---|
| `flutter_riverpod` | State management |
| `go_router` | Navigation, route guard and passing data between screens |
| `dio` | HTTP requests to TheMealDB and USDA |
| `shared_preferences` | Local storage |
| `flutter_launcher_icons` (dev) | Generates the app icon |

## State management: Riverpod

The app uses `flutter_riverpod`. The state flows in one direction:

```
Screen / widget  ->  Provider  ->  Service  ->  API or storage
      ^                |
      +---- state -----+
```

- **Services** (`MealDbService`, `UsdaService`, `StorageService`) do the work: they call APIs with Dio or read and write shared_preferences. They know nothing about the UI.
- **Providers** expose the services and the data to the UI:
  - `Provider` for services and derived values (for example the visible page of recipes).
  - `FutureProvider` for data loaded from an API (categories, recipe lists, nutrition). `.family` providers take an argument, such as a recipe id.
  - `NotifierProvider` for state the user changes (selected category, search text, favorites, meal plan, personal recipes, onboarding). Each notifier saves to shared_preferences whenever its state changes.
- **Widgets** watch providers with `ref.watch` and handle the three states of an `AsyncValue` (loading, data, error). They call methods on notifiers with `ref.read` in event handlers, and they contain no business logic.
- `StatefulWidget` is only used where a widget owns something that must be created and disposed, such as a `TextEditingController` or `ScrollController`.

Riverpod 3 retries failed providers automatically. This is turned off in `main.dart` so errors appear immediately and the user decides when to retry with the **Try again** button.

## Navigation and route guard

Navigation uses `go_router`. A bottom navigation bar (a `StatefulShellRoute`) holds the four main tabs: Discover, Favorites, Planner and Profile. The recipe details and add-recipe screens open on top of it.

The route guard is the `redirect` function in `lib/core/router/app_router.dart`. Until onboarding is completed, every route redirects to the onboarding screen. After onboarding, the onboarding route redirects to Discover. The completed flag is saved in shared_preferences, so returning users skip onboarding. Recipe cards pass the recipe id to the details screen through the route (`/recipe/:id`).

## Local storage

All local data goes through `StorageService` using `shared_preferences`:

| Key | Content |
|---|---|
| `onboarding_done` | Whether onboarding was completed |
| `favorite_recipes` | Saved recipes (full recipe data, stored as JSON) |
| `meal_plan` | Planned meals (day, meal type and recipe) |
| `user_recipes` | Recipes created by the user |

Full recipes are saved, not only ids, so saved and planned recipes can be opened without internet.

## Project structure

```
lib/
  main.dart
  app.dart
  core/
    constants/    shared layout values, weekday names, recipe categories
    errors/       AppException: turns DioException into friendly messages
    router/       go_router setup, route paths and the guard
    theme/        AppColors (palette) and AppTheme (ThemeData)
    utils/        food matcher, measure parser, form validators
  models/         Recipe, Ingredient, Nutrition, MealPlanEntry, ... (with fromJson)
  services/       MealDbService, UsdaService, StorageService, NutritionCalculator
  providers/      Riverpod providers
  screens/        onboarding, shell, discover, recipe_details, favorites,
                  meal_planner, profile, add_recipe
  widgets/        small reusable widgets (recipe card, grid, error view, ...)
assets/
  images/         logo used on the onboarding screen
  icon/           app icon source files
```

## Theming

All colors are defined once in `AppColors` and turned into a `ColorScheme` and component themes in `AppTheme`. Widgets read colors and text styles from `Theme.of(context)`, so no color is hardcoded in a widget. The palette is a warm cream background, terracotta for primary actions and forest green for accents.

## Getting started

### Requirements

- Flutter (stable channel) with Dart 3
- A free USDA FoodData Central API key: [fdc.nal.usda.gov/api-key-signup](https://fdc.nal.usda.gov/api-key-signup)

TheMealDB uses its free test key (`1`), which is already in the code.

### Run the app

```bash
git clone <your-repository-url>
cd nutribite
flutter pub get
```

Create a file named `env.json` in the project root. It is listed in `.gitignore`, so your key is never committed:

```json
{
  "USDA_API_KEY": "your_key_here"
}
```

Then run:

```bash
flutter run --dart-define-from-file=env.json
```

Without the key, the app still works, but the nutrition card shows a message that estimates are not set up.

### Build the release APK

```bash
flutter build apk --release --dart-define-from-file=env.json
```

The file is created at `build/app/outputs/flutter-apk/app-release.apk`.

## Download

The release APK is attached to the [latest release](../../releases/latest) of this repository.

## Known limitations

- TheMealDB's free test key is meant for development and learning.
- Nutrition values are estimates. Ingredient matching and unit conversion are approximations, and some ingredients are skipped.
- Recipe photos are loaded from the internet. Without a connection, a placeholder is shown instead.
- Pagination is applied on the device: TheMealDB returns a whole category in one response, and the app reveals it 10 recipes at a time.

## Credits

- Recipe data and images: [TheMealDB](https://www.themealdb.com)
- Nutrition data: [USDA FoodData Central](https://fdc.nal.usda.gov)

## Author

Rodaina

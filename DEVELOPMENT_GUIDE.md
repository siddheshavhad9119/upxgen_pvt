# upXgen Development Guide

Welcome to the **upXgen** internal development guide. This document outlines the patterns, architectures, and best practices used in this Flutter project to ensure consistency and maintainability.

---

## 1. Project Architecture & Standards

We follow a **Feature-based Clean Architecture**. Each feature is encapsulated within its own directory in `lib/features/`.

### Directory Structure
```text
lib/
├── core/               # Shared logic, constants, themes, and network clients
│   ├── network/        # Dio client and interceptors
│   ├── routing/        # GoRouter configuration
│   ├── theme/          # Material 3 theme definitions
│   └── constants/      # App-wide colors and asset paths
├── features/           # Feature-specific modules
│   └── <feature_name>/
│       ├── data/       # Models and repositories
│       ├── domain/     # Logic/Entities (optional)
│       └── presentation/ # UI Screens and Riverpod providers
└── main.dart           # App entry point
```

---

## 2. API Integration (Data Layer)

### Models
We use `freezed` and `json_serializable` for immutable models and boilerplate-free JSON conversion.

**Example Model:**
```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required int id,
    required String name,
    required String email,
    String? profileImage,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
```

### Repositories
Repositories handle network calls using the `Dio` client and are exposed via Riverpod providers.

**Guidelines:**
- Use `try-catch` blocks and rethrow errors to be handled by the UI.
- Methods should return Models or List of Models.
- Always use the `dioClientProvider`.

```dart
@riverpod
ProfileRepository profileRepository(ProfileRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ProfileRepository(dio);
}

class ProfileRepository {
  final Dio _dio;
  ProfileRepository(this._dio);

  Future<UserModel> fetchProfile() async {
    final response = await _dio.get('/profile');
    return UserModel.fromJson(response.data);
  }
}
```

---

## 3. Screen Creation & Theming

### Screen Structure
Every screen should typically be a `ConsumerWidget` or `ConsumerStatefulWidget` to access Riverpod providers.

### Theming & Styling Access
We use a Material 3 design system. Instead of hardcoding colors, use the `ThemeContext` extension for consistent styling:

```dart
// inside build(BuildContext context, WidgetRef ref)
final colorScheme = context.colorScheme;
final textTheme = context.textTheme;

return Container(
  color: colorScheme.surface, // Background of cards
  child: Text(
    'Title',
    style: textTheme.titleLarge?.copyWith(color: colorScheme.primary),
  ),
);
```

#### Color Constants (`lib/core/constants/colors.dart`)
While `colorScheme` is preferred, you can access raw colors if needed:
- `AppColors.lightPrimary` / `AppColors.darkPrimary`
- Use the utility: `AppColors.primary(context)`

#### Asset Constants (`lib/core/constants/assets.dart`)
Never type out asset paths manually.
```dart
Image.asset(AppAssets.logo);
Image.asset(AppAssets.upexgenLogoClean);
```

---

## 4. Navigation (GoRouter)

We use `GoRouter` for type-safe and declarative routing. The configuration is in `lib/core/routing/app_router.dart`.

### Navigation Techniques
- **context.go(AppRoutes.home):** Navigates to a route and replaces the stack (top-level).
- **context.push(AppRoutes.profile):** Pushes a new route onto the stack.

### Assigning Parameters
1. **Query Parameters (Dynamic):**
   ```dart
   context.push(Uri(
     path: AppRoutes.otp,
     queryParameters: {'mobileNumber': '9876543210'},
   ).toString());
   ```
   *Handle in router:* `state.uri.queryParameters['mobileNumber']`

2. **Path Parameters:**
   *Defined as:* `path: '/profile/:userId'`
   *Usage:* `context.go('/profile/42')`

---

## 5. Caching (Flutter Secure Storage)

Persistence of sensitive data (like tokens) is handled by `StorageService` in `lib/core/services/storage_service.dart`.

**Usage:**
```dart
final storage = ref.read(storageServiceProvider);

// Save data
await storage.saveToken("your_jwt_token");

// Retrieve data
final token = await storage.getToken();

// Delete data
await storage.deleteToken();
```

---

## 6. Repository Structure & Guidelines

We follow the repository pattern to isolate data fetching from UI.

### Directory Pattern
`lib/features/<feature>/data/repositories/`

### Guidelines
1. **Constructor:** Always inject `Dio` (from `dioClientProvider`).
2. **Error Handling:** Use `try-catch` and `rethrow`. The UI should handle the error (e.g., using `ref.watch(provider).when(...)`).
3. **Provider:** Always create a `riverpod` provider for the repository.

```dart
@riverpod
ProfileRepository profileRepository(ProfileRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ProfileRepository(dio);
}
```

---

## 7. Commands & Code Generation

### The Generation Stack
1. **Riverpod Generator:** For `@riverpod` annotations.
2. **Freezed:** For `@freezed` models.
3. **JSON Serializable:** For `fromJson/toJson`.

### Why `.g` files?
- They automate the wiring of dependencies.
- They ensure your models are immutable and serializable without manual code.
- They allow for "auto-disposing" providers when not in use.

### Essential Commands

| Command | Why it is used |
|---------|----------------|
| `flutter pub run build_runner build` | Generates all missing `.g` / `.freezed` files once. |
| `flutter pub run build_runner watch` | **(Recommended)** Automatically updates generated code as you save files. |
| `flutter pub run build_runner build --delete-conflicting-outputs` | Fixes issues when old generated code conflicts with new changes. |

### When to use what?
- **@freezed:** Use for every Data Model (Entity).
- **@riverpod:** Use for every Repository, Service, and StateNotifier.
- **dio.interceptors:** Use to add Auth tokens or Headers automatically (see `lib/core/network/api_interceptor.dart`).

---

## 8. Development Guidelines Summary

1. **Keep UI Dumb:** Screens should not contain business logic; use Riverpod providers.
2. **Immutability:** Use `freezed` for all data models.
3. **Consistency:** Use `AppColors` and `context.theme` for all styling.
4. **Documentation:** Comment complex logic and keep this guide updated.

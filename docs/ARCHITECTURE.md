# FieldServ Pro - System Architecture

## 1. Architectural Philosophy

The FieldServ Pro mobile application follows a **Feature-First Clean Architecture** combined with the **GetX reactive paradigm**.

The architecture ensures:
1. **Decoupling**: UI widgets have zero knowledge of data source implementations.
2. **Testability**: All business logic resides in `GetxController`s and `GetxService`s that can be instantiated and tested in isolation.
3. **Replaceability**: Mock repositories and local services can be swapped with REST or GraphQL APIs in the future without altering UI widgets or controllers.
4. **Predictability**: Unidirectional reactive data flow through Rx observables (`Rx<T>`, `RxList<T>`, `Rxn<T>`) and `Obx` widgets.

```mermaid
graph TD
    UI[View / Screen / Widget] -->|Reads & Observes| Controller[GetxController]
    Controller -->|Calls Methods| Repository[Repository Interface]
    Repository -->|Mock/Live Impl| DataSource[Mock Data / Local Storage / API]
    Storage[StorageService / GetStorage] -.->|Persists State| Controller
    Theme[ThemeService] -.->|Applies Theme| UI
```

---

## 2. Core Layers

### A. Presentation Layer (Features)
Each feature directory contains:
- `views/`: Screens and route endpoints. Extends `GetView<T>` or `StatelessWidget`.
- `widgets/`: Sub-components specific to the feature.
- `controllers/`: State holders extending `GetxController`. Manages forms, reactive state, and workflow actions.
- `bindings/`: Extends `Bindings` to inject controllers and repositories lazily or eagerly.
- `models/`: Immutable domain models with `toJson` and `fromJson`.

### B. Core Layer
Contains cross-cutting concerns:
- `constants/`: Configuration values, storage keys, validation bounds.
- `services/`: Long-lived services extending `GetxService` (e.g., `StorageService`, `ThemeService`).
- `utils/`: Reusable validation logic and dialog/snackbar helpers.
- `widgets/`: Design-system standard components (`AppButton`, `AppCard`, `AppTextField`, `StatusBadge`, `EmptyStateWidget`, etc.).

### C. App Infrastructure
- `app/routes/`: Route declarations and `GetPage` definitions.
- `app/theme/`: Centralized theme tokens, colors, typography, and dark/light Material 3 configurations.
- `app/bindings/`: Root dependency injection setup.

---

## 3. Dependency Injection & Service Lifecycle

- Long-lived core services (`StorageService`, `ThemeService`) are injected as permanent services:
  ```dart
  Get.put(StorageService(), permanent: true);
  Get.put(ThemeService(), permanent: true);
  ```
- Screen-scoped controllers are injected on-demand via GetX `Bindings`:
  ```dart
  GetPage(
    name: AppRoutes.login,
    page: () => const LoginScreen(),
    binding: AuthBinding(),
  );
  ```
- Controllers are disposed automatically when route transitions complete, preventing memory leaks.

---

## 4. Design System Tokens

| Token | Light Mode Value | Dark Mode Value | Usage |
|---|---|---|---|
| Primary | `#2563EB` | `#3B82F6` | Main brand, primary buttons, active items |
| Primary Dark | `#1D4ED8` | `#1D4ED8` | Primary button pressed state |
| Background | `#F5F7FB` | `#111827` | Scaffold background |
| Surface | `#FFFFFF` | `#1F2937` | Cards, dialogs, bottom sheets |
| Text Primary | `#111827` | `#F9FAFB` | Headings, main content |
| Text Secondary | `#64748B` | `#9CA3AF` | Supporting text, captions |
| Success | `#16A34A` | `#16A34A` | Completed jobs, punch-in |
| Warning | `#F59E0B` | `#F59E0B` | In-progress, pending approval |
| Error | `#DC2626` | `#DC2626` | Overdue, validation errors |

---

## 5. Future Backend Integration Strategy

When transitioning from mock repositories to a real backend:
1. Define abstract repository contracts (e.g. `abstract class JobRepository`).
2. Provide `MockJobRepository` and `ApiJobRepository` implementations.
3. Switch binding registration in `Binding` classes without changing a single line of UI or controller code.

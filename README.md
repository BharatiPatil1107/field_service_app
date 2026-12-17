# FieldServ Pro - Mobile Field Service Management App

FieldServ Pro is an enterprise-grade mobile application designed from scratch using Flutter and GetX for field technicians, service engineers, and dispatch operations. Built with modern Material 3 design and offline-first mock architecture, it empowers field personnel to manage work orders, schedules, attendance, materials, and customer relationships with high efficiency.

---

## Architecture Highlights

- **Dedicated Controller per View**: Every screen and view in the app has its own dedicated `GetxController`.
- **GetView Standard**: All views extend `GetView<TController>` (no raw `StatelessWidget` or `StatefulWidget`).
- **State Management & DI**: GetX (`GetMaterialApp`, `GetxController`, `Bindings`, `Obx`, `Rx`).
- **Local Persistence**: GetStorage for session, theme, and attendance state.
- **Design System**: Material 3 with customizable light and dark themes, consistent enterprise color palette, typography, and spacing tokens.
- **Map Ready**: `flutter_map` with OpenStreetMap (OSM) tile rendering and custom markers centered on Ahmedabad & Gandhinagar.
- **Mock Database**: Realistic Indian business dataset with 15 customers, 25 jobs, 8 technicians, attendance records, materials catalog, route stops, and expenses.
- **Quality Gates**: 77 automated unit and widget tests passing (100% pass rate) with 0 analyzer issues.

---

## Feature Modules & Controllers

| Module | Controller | View (`extends GetView<T>`) | Key Features |
|---|---|---|---|
| **Onboarding** | `OnboardingController` | `OnboardingScreen` | 3 interactive slides, smooth indicators, skip/continue |
| **Authentication** | `AuthController` | `LoginScreen` | Form validation, Quick Demo login, Forgot password sheet |
| **Main Shell** | `MainNavigationController` | `MainNavigationScreen` | 5-tab bottom navigation, back button exit protection |
| **More Menu** | `MoreMenuController` | `MoreMenuScreen` | Profile summary, 8-module directory, logout dialog |
| **Dashboard** | `DashboardController` | `DashboardView` | KPI summary cards, today's schedule, quick actions, mini map |
| **Attendance** | `AttendanceController` | `AttendanceView` | Punch In/Out with simulated GPS, duration timer, shift logs |
| **Jobs** | `JobsController` | `JobsView` | Search, priority filters, tabbed status sorting |
| **Job Details** | `JobDetailsController` | `JobDetailsView` | Start/Pause/Complete lifecycle, checklist, customer actions |
| **Timer** | `TimerController` | `TimerView` | Active job stopwatch, manual time entries, timesheets |
| **Worksheets** | `WorksheetsController` | `WorksheetsView` | Dynamic checklist, photo attachments, digital signature pad |
| **Materials** | `MaterialsController` | `MaterialsView` | Searchable parts catalog, stock +/- quantity, cost total |
| **Map** | `MapViewController` | `MapView` | OpenStreetMap, multi-markers, route polylines, stop sheet |
| **Routes** | `RoutesController` | `RoutesView` | Stop sequencing, ETA, distance, mark completed |
| **Customers** | `CustomersController` | `CustomersView` | 15 customer profiles, search, quick call/message/navigate |
| **Customer Detail** | `CustomerDetailsController` | `CustomerDetailsView` | Contact info, address, service history, active jobs |
| **Quick Visits** | `VisitsController` | `VisitsView` | Fast ad-hoc job creation on the field |
| **Expenses** | `ExpensesController` | `ExpensesView` | Expense claim logging, category breakdown, totals |
| **Team** | `TeamController` | `TeamView` | 8 technicians directory, department filter, dispatch status |
| **Analytics** | `AnalyticsController` | `AnalyticsView` | Completion rates, total revenue, weekly bar chart |
| **Notifications** | `NotificationsController` | `NotificationsView` | Alert feed, mark all read, job alerts |
| **Profile** | `ProfileController` | `ProfileView` | Technician profile editing, avatar, contact updates |
| **Settings** | `SettingsController` | `SettingsView` | Light/Dark theme toggle, push alerts, offline sync |

---

## Running the App

### Prerequisites
- Flutter SDK (3.35.x or later)
- Dart SDK (3.9.x or later)
- Connected Android/iOS device or emulator

### Commands
```bash
# Fetch dependencies
flutter pub get

# Run static analysis (0 issues)
flutter analyze

# Run all 77 automated tests
flutter test

# Run application on target device
flutter run
```

---

## Documentation Links

- [Implementation Status](docs/IMPLEMENTATION_STATUS.md)
- [Development Plan](docs/DEVELOPMENT_PLAN.md)
- [Testing Guide & Results](docs/TESTING.md)

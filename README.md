# Subscription App

A Flutter demo application showcasing an onboarding flow, a paywall screen with subscription plan selection, and a main content screen — all with persistent subscription state.

## Screenshots

| Onboarding | Paywall | Home |
|:---:|:---:|:---:|
| Multi-step onboarding with smooth page transitions | Plan selection (Monthly / Annual) with purchase simulation | Post-subscription home screen with plan details |

---

## Architecture

The project follows a **feature-first** structure combined with the **BLoC / Cubit** pattern for state management.

### Key Architectural Decisions

| Concern | Solution |
|---|---|
| **State management** | `flutter_bloc` — `SubscriptionCubit` manages the subscription lifecycle |
| **Navigation** | `go_router` with declarative redirects based on subscription state |
| **Persistence** | `shared_preferences` for storing subscription status locally |
| **Theming** | Centralized `AppTheme` class with gradients, colors and consistent design tokens |
| **Separation of concerns** | Repository pattern (`SubscriptionRepository`) isolates data access from business logic |

### Data Flow

```
User action
    ↓
PaywallScreen → SubscriptionCubit.purchase(plan)
    ↓
SubscriptionCubit → SubscriptionRepository.subscribe(plan)
    ↓                   (writes to SharedPreferences)
SubscriptionCubit emits Subscribed state
    ↓
GoRouter.refreshListenable → redirect to /home
```

---

## Project Structure

```
lib/
├── main.dart                          # Entry point — initializes dependencies
│
├── app/                               # App-level configuration
│   ├── app.dart                       # Root widget with BlocProvider & MaterialApp.router
│   ├── router.dart                    # GoRouter setup with declarative redirects
│   └── theme.dart                     # AppTheme — colors, gradients, design tokens
│
├── features/                          # Feature modules (screen-per-folder)
│   ├── onboarding/
│   │   └── onboarding_screen.dart     # Multi-step onboarding with PageView
│   ├── paywall/
│   │   └── paywall_screen.dart        # Plan selection + purchase simulation
│   └── home/
│       └── home_screen.dart           # Post-subscription content screen
│
└── subscription/                      # Subscription domain layer
    ├── subscription_cubit.dart        # Business logic (check, purchase, reset)
    ├── subscription_state.dart        # State classes (Initial, Loading, Subscribed, etc.)
    └── subscription_repository.dart   # SharedPreferences persistence layer
```

---

## Getting Started

### Prerequisites

- Flutter SDK ≥ 3.9.0
- Android Studio / Xcode (for emulators)

### Run

```bash
# Install dependencies
flutter pub get

# Run on a connected device or emulator
flutter run
```

---

## Dependencies

| Package | Purpose |
|---|---|
| `flutter_bloc` | State management via Cubit |
| `go_router` | Declarative navigation with redirects |
| `shared_preferences` | Local persistence for subscription data |
| `smooth_page_indicator` | Onboarding page dots indicator |
| `google_fonts` | Custom typography |

---

## What I Would Improve With More Time

### Testing
- **Unit tests** for `SubscriptionCubit` and `SubscriptionRepository` with mocked `SharedPreferences`.
- **Widget tests** for each screen (onboarding, paywall, home) to verify UI behavior and state transitions.
- **Integration tests** for the full user flow: onboarding → paywall → purchase → home.

### Architecture & Code Quality
- **Introduce a proper DI framework** (e.g. `get_it` + `injectable`) instead of manual dependency wiring in `main.dart`.
- **Add a domain layer** with use-cases (`PurchaseSubscriptionUseCase`, `CheckSubscriptionUseCase`) to further decouple business logic from the Cubit.
- **Create reusable UI components** — extract common widgets like gradient buttons, feature rows, and card styles into a shared widget library.
- **Error handling** — add proper error states to the Cubit, show user-facing error messages on purchase failure, and implement retry logic.

### Features
- **Real in-app purchases** via `in_app_purchase` or RevenueCat SDK instead of the simulated delay.
- **Subscription expiry logic** — track plan duration and handle renewals/cancellations.
- **Restore purchases** functionality (currently a placeholder in the paywall footer).
- **Deep linking** support for promotional URLs that lead directly to the paywall.
- **Localization** (l10n) — extract all user-facing strings into ARB files for multi-language support.

### UI/UX Polish
- **Animated transitions** between subscription states (e.g. confetti on successful purchase).
- **Skeleton loading states** instead of simple spinners.
- **Accessibility** — add semantic labels, increase tap target sizes, and test with screen readers.
- **Dark/light theme toggle** — currently dark-only; add a light theme variant.

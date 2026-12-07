# Interactive Case Study Demos for Bassera AI & YallaGo Walkthrough

We have successfully built and integrated two new interactive Flutter case study demos for **Bassera AI (بصيرة)** and **YallaGo (يلا جو)** into the live interactive showcase section.

## Changes Made

### 1. Bassera AI Interactive Demo ([basera_ai_demo.dart](file:///D:/portfolio_live_showcase/lib/demos/basera_ai_demo.dart))
- **Beat 0 (Wizard)**: 6-step project assessment wizard with financial and market inputs.
- **Beat 1 (Inference Pipeline)**: Animated Scikit-Learn DecisionTree model pipeline trained on 165,000+ launches.
- **Beat 2 (Success Probability Gauge)**: Interactive 88% launch success probability gauge with key drivers.
- **Beat 3 (Unit Economics)**: Profit margin breakdown (42%), break-even unit sales target (210 units), and ±10% financial sensitivity analysis.
- **Beat 4 (Arabic PDF Export)**: Simulated ReportLab Arabic PDF executive report generator with download & share actions.

### 2. YallaGo Interactive Demo ([yalla_go_demo.dart](file:///D:/portfolio_live_showcase/lib/demos/yalla_go_demo.dart))
- **Beat 0 (Customer Storefront)**: Interactive hero banner slider, category grids, and product search.
- **Beat 1 (Admin Control Portal)**: Role-Based Access Control (RBAC) portal with live sales analytics ($12,480) and order counts.
- **Beat 2 (Product CRUD Management)**: Admin product management form with image upload status.
- **Beat 3 (Push Notifications Broadcaster)**: FCM broadcast notification dispatcher with instant audience delivery.
- **Beat 4 (Offline Hive Cart)**: Local Hive DB shopping cart caching with total balance calculation.

### 3. Registration & Verification ([demos.dart](file:///D:/portfolio_live_showcase/lib/showcase/demos.dart), [profile_data.dart](file:///D:/portfolio_live_showcase/lib/portfolio/profile_data.dart))
- Registered `baseraAi` and `yallaGo` in `buildDemos()` and `Profile.caseStudies`.
- Formatted all Dart source files (`dart format`).
- Verified `flutter analyze` -> `No issues found!`.
- Verified `flutter test` -> `All 112 tests passed!`.

# Fully Interactive Flutter UI Demos for Bassera AI & YallaGo

This plan outlines replacing the static network images in `BaseraAiDemo` and `YallaGoDemo` with **fully interactive, custom-built Flutter UI widget sessions** (complete with state machines, animations, live forms, interactive gauges, and RBAC toggles) matching the high fidelity of Matjarkom, Build-Guard, Brew & Bloom, and TrustSafe.

## User Review Required

> [!IMPORTANT]
> **Fully Interactive UI Demos:**
> 1. **Bassera AI (بصيرة) Demo (`lib/demos/basera_ai_demo.dart`)**:
>    - **Step 0 (Wizard)**: Interactive 6-step project assessment wizard with live form inputs and data quality score meter.
>    - **Step 1 (Inference Pipeline)**: Animated Scikit-Learn DecisionTree model inference running via FastAPI backend.
>    - **Step 2 (Success Probability Gauge)**: Custom hand-painted/animated 88% success probability gauge with risk factor breakdown.
>    - **Step 3 (Unit Economics)**: Interactive unit economics card with profit margin, break-even target, and sensitivity analysis bars.
>    - **Step 4 (Arabic PDF Report)**: Executive Arabic ReportLab PDF preview generator with download & share buttons.
> 2. **YallaGo (يلا جو) Demo (`lib/demos/yalla_go_demo.dart`)**:
>    - **Step 0 (Storefront)**: Customer e-commerce app with auto-driving promo banner, category chips, and product grid.
>    - **Step 1 (Admin Dashboard)**: RBAC Admin control panel with live store revenue analytics ($12,480) and order counts.
>    - **Step 2 (Product CRUD)**: Admin product management form with image upload status and input fields.
>    - **Step 3 (FCM Notifications)**: Broadcast push notification dispatcher with real-time payload preview.
>    - **Step 4 (Hive Cart)**: Local Hive DB offline shopping cart with stepper and running total calculation.

## Proposed Changes

### [Component Name] Interactive Demos
#### [MODIFY] [basera_ai_demo.dart](file:///D:/portfolio_live_showcase/lib/demos/basera_ai_demo.dart)
- Re-implement `BaseraAiDemo` as a stateful live session with 5 rich interactive screens and smooth transitions.

#### [MODIFY] [yalla_go_demo.dart](file:///D:/portfolio_live_showcase/lib/demos/yalla_go_demo.dart)
- Re-implement `YallaGoDemo` as a stateful live session with 5 rich interactive screens and smooth transitions.

### Verification Plan

#### Automated Tests
- Run `flutter analyze` to ensure zero linter or compiler warnings.
- Run `flutter test` to verify that all 112+ widget and tour tests pass successfully.
- Run `flutter build web --release` to verify successful Vercel compilation.

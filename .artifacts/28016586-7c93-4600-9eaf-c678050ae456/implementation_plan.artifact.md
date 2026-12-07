# Interactive Case Study Demos for Bassera AI & YallaGo

This plan outlines adding **Bassera AI (بصيرة)** and **YallaGo (يلا جو)** as two fully interactive Flutter case study demos inside the portfolio's interactive showcase section.

## User Review Required

> [!IMPORTANT]
> **Two New Interactive Case Study Demos:**
> 1. **Bassera AI (بصيرة) Demo (`lib/demos/basera_ai_demo.dart`)**:
>    - **Wizard Step**: 6-Step interactive project profile assessment.
>    - **Inference Beat**: Animated Machine Learning pipeline status (Scikit-Learn model trained on 165k+ launches).
>    - **Success Score Gauge**: Interactive Feasibility Score & Risk Analysis.
>    - **Unit Economics**: Dynamic profit margin, break-even unit sales target, sensitivity analysis (±10%).
>    - **Arabic PDF Export**: Simulated ReportLab Arabic PDF report generation.
> 2. **YallaGo (يلا جو) Demo (`lib/demos/yalla_go_demo.dart`)**:
>    - **Customer Storefront**: Interactive categories, search, and Hive offline cart.
>    - **Admin Control Panel**: Live store metrics, sales revenue, and total order counts.
>    - **Role-Based Routing (RBAC)**: Switching between Admin control portal and Customer app UI.
>    - **Push Notifications (FCM)**: Live FCM broadcast notification dispatcher simulation.
>
> Both demos will be registered in `demos.dart`, `profile_data.dart`, and `portfolio_page.dart` with interactive `LivePhone` preview widgets.

## Proposed Changes

### Interactive Demos
#### [NEW] [basera_ai_demo.dart](file:///D:/portfolio_live_showcase/lib/demos/basera_ai_demo.dart)
- Create `BaseraAiDemo` widget with multi-step interactive screens (Wizard, Inference, Success Probability Gauge, Unit Economics, Arabic PDF report).

#### [NEW] [yalla_go_demo.dart](file:///D:/portfolio_live_showcase/lib/demos/yalla_go_demo.dart)
- Create `YallaGoDemo` widget with multi-step interactive screens (Customer Storefront, Admin Control Dashboard, Product Management, Broadcast FCM Notifications, Offline Hive Cart).

#### [MODIFY] [demos.dart](file:///D:/portfolio_live_showcase/lib/showcase/demos.dart)
- Register `baseraAi` and `yallaGo` in `buildDemos()` and export their step specs.

#### [MODIFY] [profile_data.dart](file:///D:/portfolio_live_showcase/lib/portfolio/profile_data.dart)
- Add `basera_ai` and `yalla_go` into `Profile.caseStudies` so they appear seamlessly in the Interactive Case Studies grid.

### Verification Plan

#### Automated Tests
- Run `flutter analyze` to ensure zero linter/compiler issues.
- Update `test/portfolio_test.dart` to verify all 6 case studies lay out cleanly across all breakpoints (360px to 1440px).
- Run `flutter test` to verify all widget and layout tests pass 100%.

# Creative Hero Redesign & Project Additions (Bassera & Yalla Go)

This plan outlines the implementation of removing the phone mockup from the Hero section, replacing it with a creative interactive Developer Impact & Value Showcase (Experience Stats, How I Help Companies, Core Tech), and adding two new production projects: **Bassera (بصيرة)** and **Yalla Go (يلا جو)**.

## User Review Required

> [!IMPORTANT]
> **Hero Section Overhaul:** We will remove the `LivePhone` mockup from the `_Hero` section and replace it with a **Creative Developer Value Showcase**:
> 1. **Experience & Impact Stats Card**: Highlighting 2+ years of Flutter experience, 6+ projects delivered, 100% Clean Architecture & BLoC compliance.
> 2. **How I Help Companies Card**: Explaining scalable architecture, AI/cloud integrations, offline-first data, and 60fps performance optimization.
> 3. **Core Skills Card**: Quick-access interactive tech stack badges.
>
> **Adding New Projects (Bassera & Yalla Go):**
> 1. **Bassera (بصيرة)**: AI Computer Vision & Smart Accessibility Assistant app.
> 2. **Yalla Go (يلا جو)**: Smart Ride-Hailing & Real-Time Delivery Tracking app.
> Both projects will be added to `Profile.codeProjects`, `Profile.caseStudies` / featured listings, and skills evidence in English & Arabic.

## Proposed Changes

### [Component Name] Profile Data & New Projects (`lib/portfolio/profile_data.dart`)
- Add **Bassera (بصيرة)** to `Profile.codeProjects` with full English & Arabic descriptions, feature bullet points, tech stack (`Flutter`, `BLoC`, `AI Vision`, `Clean Architecture`), and repository links.
- Add **Yalla Go (يلا جو)** to `Profile.codeProjects` with full English & Arabic descriptions, feature bullet points, tech stack (`Flutter`, `Cubit`, `Google Maps/OSM`, `Firebase`, `Clean Architecture`), and repository links.
- Update `Profile.skills` evidence references to include Bassera and Yalla Go.

### [Component Name] Hero Section Redesign (`lib/portfolio/portfolio_page.dart`)
- Update `_Hero`:
  - Remove `LivePhone` from the right side.
  - Create `_HeroImpactGrid`: A creative 2-column or 3-card layout on the right side:
    - **Experience & Metric Highlights** (`2+ Years Experience`, `6+ Projects`, `100% Clean Architecture`).
    - **"How I Help Companies" Value Section** (Scalable Architecture, AI & Cloud Integrations, High Performance & Offline Persistence).
    - **Interactive Tech Badges**.

### [Component Name] Test Suite (`test/portfolio_test.dart`)
- Update any layout tests or project count assertions to accommodate the new projects and Hero redesign.
- Ensure all 87+ widget tests and layout checks pass 100%.

## Verification Plan

### Automated Tests
- Run `flutter analyze` to ensure zero linter or compiler warnings.
- Run `flutter test` to verify that all widget, layout, and responsive tests pass across all breakpoints (360px to 1440px).

### Manual Verification
- Test the redesigned Hero section in desktop, tablet, and mobile views in both English and Arabic.
- Verify Bassera and Yalla Go projects appear in the open-source projects section with full details and responsive styling.

# Mohamed Nasr Eldeen — Flutter Developer

A Flutter web portfolio with an introduction, skills, public-source projects, interactive case studies, architecture notes, experience, education and contact links, plus an interactive showcase that presents four mobile app experiences as one guided player. The case study screens are rendered with Flutter widgets and animations, not a slideshow of screenshots, including Arabic right-to-left interfaces and interactive states.

- Live portfolio: https://portfolioliveshowcase.vercel.app/
- Source: https://github.com/Mohamednasr11/portfolio_live_showcase

## Featured case studies

| Project | Beats | Showcase focus |
| --- | ---: | --- |
| Matjarkom | 9 | Arabic RTL e-commerce, OTP journey, cart and checkout, AI-assistant interaction |
| Build-Guard | 7 | Construction safety experience, scan flow, defect analysis, risk verdict and repair guidance |
| Brew & Bloom | 6 | Coffee ordering, product customisation, order summary, delivery tracking and rewards |
| TrustSafe | 6 | Enterprise document vault, access permissions, biometric unlock and security settings |

The tour contains 28 guided beats in total. Each beat demonstrates a UI state and includes technical notes for explaining implementation decisions in an interview.

> Scope note: this repository is the interactive portfolio and showcase layer. A demonstrated screen or simulated flow is not proof that the corresponding production backend, payment provider, AI service or external integration is connected. The landing page and the player both disclose this in the interface, and the notes below distinguish implemented product work from showcase-only interactions.

## What is real and what is simulated

- The case studies are live widget trees, not screenshots. Their data, network calls, AI responses and device features are simulated. Evidence: `lib/portfolio/portfolio_page.dart:632`, `lib/showcase/shell.dart:665`.
- Matjarkom has public source at https://github.com/Mo-Nasr-Eldeen/ITI-Final-Project and a reachable web build at https://iti-final-project-w77f.vercel.app/. Its description follows that project's README; its backend was not exercised here. Evidence: `lib/portfolio/profile_data.dart`, `PROJECT_STATUS.md`.
- Build-Guard, Brew & Bloom and TrustSafe have no verified public app repositories or backend integrations. They are presented as UX case studies, not production apps.
- Android build and device execution, real backend flows, performance budgets, full accessibility auditing and Vercel cloud execution were not verified.

## Visual previews

Captured from the local release build in Edge at desktop and mobile viewports on 2026-11-13.

![Desktop portfolio](docs/screenshots/portfolio-desktop.png)
![Mobile case studies](docs/screenshots/portfolio-mobile.png)
![Mobile introduction](docs/screenshots/portfolio-mobile-hero.png)

## Run locally

Requirements: Flutter SDK compatible with the Dart constraint in `pubspec.yaml`.

```sh
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
flutter build web --release
```

Local validation used Flutter 3.47.9 / Dart 3.13.7; these commands ran successfully on 2026-11-13 and the release output is `build/web`.

To build a separate production bundle and run the full static checks:

```sh
flutter build web --release --output build/web-release
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test --reporter expanded
```

## Routes

The root route opens the portfolio. These hash routes open the player directly and keep a portfolio page beneath it for back navigation. Evidence: `lib/main.dart:9`, `lib/showcase/showcase_page.dart`.

- `/#/showcase`
- `/#/showcase?demo=matjarkom`
- `/#/showcase?demo=build_guard`
- `/#/showcase?demo=brew_and_bloom`
- `/#/showcase?demo=trustsafe`

## Player controls

Keyboard bindings and on-screen touch controls are implemented in `lib/showcase/shell.dart:35`, with tests in `test/shell_test.dart`.

| Key | Action |
| --- | --- |
| → / D | Next beat |
| ← / A | Previous beat |
| Shift + → / ← | Next / previous project |
| Space | Play / pause auto-advance |
| S | Cycle playback speed |
| N | Toggle speaker notes |
| M | Toggle captions |
| R | Restart current project |
| 1–4 | Jump to a project |

## Project structure

```
lib/
  portfolio/   landing page, profile data and public project descriptions
  showcase/    presentation shell, controller, tour model, theme and device frame
  demos/       self-contained Flutter widget trees for each showcased app
assets/
  fonts/       Syne, DM Sans and Noto Sans Arabic
  matjarkom/   product artwork
  buildguard/  construction and scan artwork
  brewbloom/   coffee and product artwork
test/          widget, tour engine, shell and render-gate tests
tool/          font preparation, verification and the Vercel build script
web/           Flutter web entry point, PWA metadata and loading fallback
.github/       continuous integration workflow
```

Key files:

- `lib/main.dart` — `MaterialApp` and route creation.
- `lib/portfolio/profile_data.dart` — profile and public project descriptions.
- `lib/portfolio/portfolio_page.dart` — responsive landing page and the player beneath it.
- `lib/showcase/demos.dart` — the source of truth for the project list, beat sequence, captions, speaker notes and technology labels. Add a step there and implement its widget in the matching demo file.
- `lib/showcase/` — timeline, shell, theme and phone frame.
- `lib/demos/` — self-contained case study widgets.

## Fonts

CanvasKit resolves a `TextStyle.family` against the font's internal name table, so the bundled faces are normalised and checked by the scripts in `tool/`:

```sh
python tool/prepare_fonts.py
python tool/check_fonts.py
```

The fonts are bundled rather than loaded from a third-party CDN.

## Quality checks

GitHub Actions runs the following on every push and pull request:

1. Install Flutter dependencies.
2. Check Dart formatting.
3. Run `flutter analyze`.
4. Run the widget and unit test suite.
5. Build the Flutter Web release bundle and upload it as a workflow artifact.

The CI result is the source of truth for whether a given commit passes these checks; a clean local edit or commit does not imply the workflow passed.

Latest full local run: 87 tests passed, analyzer reported no issues, release web build passed. The tests cover responsive layouts, the external-link allowlist, the simulation notice, selected-case navigation, deep links, clipboard feedback, metadata, sharing artwork and build configuration. The landing page uses a higher-contrast body colour and the tests enforce 4.5:1 contrast for the checked foreground and background combinations, which is not a claim of a complete accessibility audit. Evidence: `test/portfolio_test.dart`, `PROJECT_STATUS.md`.

Browser checks exercised all four card-to-player flows, all 28 tour beats, keyboard switching and playback, back navigation, a mobile TrustSafe deep link, the section menu and contact navigation, with no runtime exceptions or console errors observed in that run.

## Deployment

This is a Flutter Web application, and the live URL above is the existing showcase address. Commits alone do not prove the hosted site has been redeployed.

`vercel.json` invokes `bash tool/vercel_build.sh` before serving `build/web`, with an SPA rewrite. The script stops on failed formatting, analysis, tests or build, and its locally installed SDK path passed all gates. The cloud SDK-bootstrap branch pins Flutter 3.47.9 but has not run on Vercel, and cloud resource limits and deployment protection were not tested.

If the project is configured through the Vercel dashboard instead, use a Flutter-capable build environment:

- Install command: `flutter pub get` (after installing and configuring the Flutter SDK in the build environment)
- Build command: `flutter build web --release`
- Output directory: `build/web`

Do not configure Vercel to serve the repository root as a static site.

Pushing a branch and promoting a preview or production deployment are separate authorizations. A public repository alone does not authorize publication; after authorization, deploy and verify the returned URL before promoting it.

## Audit and roadmap

`PORTFOLIO.md` records workspace discovery and priorities. `PROJECT_STATUS.md` records evidence, completed changes, test results, unverified items and remaining decisions.

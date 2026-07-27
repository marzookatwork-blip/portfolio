# Marzook — Portfolio (Flutter Web)

A premium, responsive personal portfolio for a Senior Mobile Application
Developer, built with Flutter Web and Material 3.

## Stack

- Flutter Web + Dart, Material 3
- `google_fonts` — Sora (display) + Inter (body)
- `flutter_animate` — scroll/entrance animations
- `lottie` — reserved for hero/section motion graphics
- `responsive_framework` — breakpoint-driven responsive scaling
- `go_router` — routing (single-page today, ready to expand)
- `url_launcher` — CV download, mailto, socials

## Folder structure

```
lib/
├── main.dart                     # App entry, router, theming
├── core/
│   ├── theme/                    # AppColors, AppTheme, ThemeController
│   ├── constants/                # All personal copy/content lives here
│   └── utils/                    # Responsive breakpoint helpers
├── models/                       # SkillCategory, ExperienceItem, ProjectItem
├── widgets/
│   ├── navbar/, hero/, about/, skills/, experience/,
│   │   projects/, resume/, contact/, footer/, common/
└── screens/
    └── portfolio_page.dart       # Composes every section + scroll-spy nav
```

## Getting started

```bash
flutter pub get
flutter run -d chrome
```

## Before you ship

1. **Replace placeholder content** in `lib/core/constants/app_constants.dart`
   and the `models/` files with your real email, links, and project links.
2. **Add your resume** at `assets/resume.pdf`.
3. **Add real icons** — replace the placeholders under `web/icons/` and
   `web/favicon.png` (use `flutter pub run flutter_launcher_icons` or design
   your own 192/512/maskable PNGs), plus an `web/icons/og-image.png` for link
   previews (1200×630 recommended).
4. **Swap the phone mockup** in `lib/widgets/hero/phone_mockup.dart` for a
   real app screenshot if you'd like (wrap an `Image.asset` in the frame).
5. **Contact form**: the form currently opens a pre-filled `mailto:` link as
   a zero-backend fallback. For real submissions without leaving the page,
   wire `_sendMessage` in `lib/widgets/contact/contact_section.dart` to
   Formspree, EmailJS, or your own endpoint.

## Deploying to GitHub Pages

This repo includes `.github/workflows/deploy.yml`, which builds and deploys
on every push to `main` using GitHub Actions + Pages.

1. In your repo settings → **Pages**, set the source to **GitHub Actions**.
2. Edit `.github/workflows/deploy.yml` and set `--base-href` to match your
   repository name, e.g. `/marzook-portfolio/` (or remove the flag entirely
   if this is a `<username>.github.io` user/org site).
3. Push to `main` — the site builds and deploys automatically.

### Manual build (optional)

```bash
flutter build web --release --base-href "/<repo-name>/"
# Output is in build/web — push that folder to your gh-pages branch
# if you prefer manual deploys over the Actions workflow.
```

## Performance notes

- Uses `flutter build web --release` (tree-shaken icons, minified JS).
- Fonts are loaded via `google_fonts`, which caches web font files —
  consider bundling font files locally if you want to avoid the Google
  Fonts network request entirely.
- Sections are lightweight `StatelessWidget`s with `GridView.builder` /
  const constructors where possible to minimize rebuild cost during scroll.

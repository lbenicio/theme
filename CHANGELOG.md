# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]


## [0.8.0] - 2026-12-06

### Added

- Track navigation, primary calls to action, email-link clicks, theme changes, contact and newsletter form activity, and privacy-safe on-site search outcomes in GA4.
- Document the event parameters, custom definitions, and report recipes for each GA4 property.

### Changed

- Store search terms, filters, and pagination in query parameters so search states can be shared and restored with browser navigation. Migrate existing fragment-based search links. Custom analytics events continue to omit search terms.

## [0.7.2] - 2026-11-27

### Fixed

- Avoid repeating the site name in document and social titles when a page title matches it.
- Emit a single SEO description meta tag per page.

## [0.7.1] - 2026-11-26

### Added

- Configure a production-only Google Ads destination through the existing Google tag, with standalone initialization when GA4 is not configured.
- Honor Hugo's Google Analytics disable and Do Not Track privacy settings for the Google Ads destination.

## [0.7.0] - 2026-11-24

### Changed

- Derive the external Publications navigation link from `aboutOrigin`; remove the separate `publicationsOrigin` setting.
- Normalize trailing slashes on external About and Blog origins before appending navigation paths.

## [0.6.1] - 2026-11-20

### Added

- Markdown output for home, single, list, taxonomy, term, and 404 pages.

### Changed

- Replace Umami with Hugo's embedded Google Analytics 4 partial, configured through `services.googleAnalytics` and limited to production builds.
- Send theme navigation events through Google Analytics using `gtag` and `data-ga-event` attributes.

## [0.6.0] - 2026-11-11

### Changed

- Use Hugo's Dart Sass transpiler and Sass `@use` modules, removing the deprecated LibSass and `@import` paths.
- Document Dart Sass as a build prerequisite; Hugo Extended is no longer required.

## [0.5.0] - 2026-11-08

### Added

- Unit tests for the analytics, obfuscation, Open Graph image, and release command packages.
- CI checks for Prettier formatting, Go linting, unit tests, and Codecov coverage reporting.

### Changed

- Rename the Go module path to `github.com/lbenicio/theme` and require Go 1.27.0.
- Format maintained frontend assets with Prettier and restrict the auto-merge workflow to the permissions it needs.

### Fixed

- Extract CSS class names without including unescaped pseudo-class suffixes, while preserving escaped class names.
- Keep analytics endpoint response bodies out of error logs.

## [0.4.5] - 2026-10-31

### Performance

- Cache repeated inline JavaScript rewrites during a build to avoid repeating token-map work on generated pages.

## [0.4.4] - 2026-10-31

### Performance

- Count changed files without rescanning every generated asset once per obfuscation token.

## [0.4.3] - 2026-10-31

### Changed

- Bumped the project patch version to `0.4.3` and documented it in the README.

## [0.4.2] - 2026-10-16

### Added

- **Server error page** (`layouts/500.html`) — reusable 500 error presentation for static deployments.

### Changed

- **Error page rendering** — 404 and 500 pages now share the `error-page.html` partial for consistent styling and navigation.

## [0.4.1] - 2026-10-16

### Added

- **Class-name obfuscation** — deterministic HTML, CSS, and JavaScript obfuscation with protected classes, IDs, and data attributes for production builds.
- **Calendar refinements** — compact timeline rendering, fixed year ranges, trailing empty cells, and taller day cells.

### Changed

- **Development output** — class names remain readable locally; obfuscation is limited to production builds.
- **Hero layout** — increased the fallback hero minimum height from 10rem to 20rem.
- **Header routing** — publications and contact links remain internal when those sections exist locally.

### Fixed

- **Contact encryption** — enforce PGP encryption and encrypt all visitor fields in the submitted payload.
- **Contact submission** — send a flat form payload and prevent double submissions.
- **CSS obfuscation** — preserve arbitrary-value selectors containing escaped dots.
- **Analytics** — load Umami only in production environments.

## [0.4.0] - 2026-06-21

### Added

- **Calendar template** (`layouts/_default/calendar.html`) — month, day, and year views with calendar-grid rendering, prev/next navigation, post links in day cells, and a month-level post card list.
- **Content adapter** (`_content.gotmpl`) — auto-generates virtual year, month, and day calendar pages from post dates at build time. Zero stub files required.
- **Blog subnav** (`layouts/partials/blog-subnav.html`) — secondary navigation with Tags, Categories, and Calendar links for the blog section.
- **Grid utilities** in SCSS: `.grid-cols-4` through `.grid-cols-7`, responsive variants up to `.xl:grid-cols-6`, and `xl` breakpoint at 1280px.
- **Ring utilities**: `.ring-primary`, `.ring-inset` added to `_borders.scss`.
- **Arbitrary-value classes**: `.text-[8px]`, `.text-[9px]`, `.min-h-[80px]`, `.min-h-[120px]`, `.gap-px`, `.rounded-sm`, `.text-muted-foreground/30`, `.text-muted-foreground/50`.

### Changed

- **Workflow URL resolution**: both deploy workflows now query GitHub API for cross-repo Pages URLs and write a dynamic `/tmp/hugo-dynamic.toml` config. Hardcoded URLs in `hugo.toml` replaced with localhost dev defaults.
- **Go version**: CI workflows updated from Go 1.23 to 1.26 to match `go.mod` requirements.
- **Action versions**: synced across blog and home deploy/release workflows (`cache@v5`, `setup-go@v6`, `deploy-pages@v5`, `upload-pages-artifact@v5`, etc.).

### Removed

- **Calendar stub file generation** — the CI `Generate calendar pages` step and local `scripts/generate-calendar-pages.sh` are no longer needed; the content adapter handles everything.
- **Week view** — removed from calendar template; the month grid with day links and post list covers the same use case with less complexity.

## [0.3.0] - 2026-06-20

### Added

- **SCSS framework** — replaced Tailwind CSS and PostCSS with a custom SCSS framework processed natively by Hugo Pipes (`css.Sass`). No Node.js required.
- **Design tokens** — CSS custom properties for colors, spacing, typography, shadows, and transitions in `_variables.scss`.
- **Utility-first SCSS** — 14 partials covering reset, typography, layout, spacing, sizing, colors, borders, effects, interactive, components, dark mode, responsive, and dynamic styles.
- **Go CLI tools** in `cmd/`:
  - `obfuscate` — deterministic class/id/data-attribute obfuscator for built HTML/CSS/JS.
  - `ogimage` — generates 1200×630 OG social preview cards (also available as Hugo-native partial).
  - `release` — changelog generator from conventional commits.
  - `analytics` — event sender to HTTP endpoint.
- **Protected names** in obfuscator for critical classes (`sr-only`, `skip-to-content`), data attributes (contact form, PGP, analytics), and element IDs (theme toggle, mobile menu).
- **Global button reset** in SCSS — `appearance: none`, no border/background/padding on all `<button>` elements.

### Changed

- **About page**: converted from list (`_index.md`) to leaf bundle single page (`index.md`). Template moved to `layouts/about/single.html`.
- **Timeline page**: converted from list (`_index.md`) to leaf bundle single page (`index.md`). Template moved to `layouts/timeline/single.html`.
- **Contact page**: already a single page; template at `layouts/contact/single.html`.
- **Directory structure**: static files under `static/static/` (served with `/static/` URL prefix), processed assets under `assets/assets/` (served with `/assets/` URL prefix).
- **Header styling**: theme toggle button simplified to match nav link appearance; navbar uses `gap` utilities for spacing.
- **Font loading**: fonts served from `assets/assets/fonts/` via Hugo Pipes; preload uses `resources.Get`.
- **CSS delivery**: no fingerprint or integrity hashes (to avoid GitHub Pages CDN mismatch); served at `/assets/scss/main.min.css` and `/assets/css/fonts.min.css`.
- **Theme config**: reduced `theme.toml` to essentials — only social handler defaults remain; all page content sourced from front matter.
- **Hugo version**: minimum `0.163.0` (uses `css.Sass` instead of deprecated `resources.ToCSS`).

### Removed

- **Node.js dependency**: deleted `package.json`, `package-lock.json`, `node_modules/`, `tailwind.config.cjs`, `postcss.config.cjs`, `tsconfig.json`, `eslint.config.ts`, `vitest.config.ts`, `playwright.config.ts`, all `scripts/*.mjs`, and `tests/`.

### Fixed

- Obfuscator: prevent class name substring replacement inside `querySelector` attribute selectors (e.g. `[data-pgp-block]` broken by `block` class renaming).
- Obfuscator: handle Hugo-minified unquoted HTML attributes (`class=sr-only`).
- Obfuscator: sort CSS replacements by length to prevent partial prefix matches.
- CSS: use `\Q...\E` literal matching for selectors with special characters.
- JS: use single-quoted strings in inline scripts to avoid `jsonify` double-quote nesting.
- CDN: removed fingerprinting to prevent SRI mismatch on GitHub Pages.
- SCSS: use uppercase `HSL()` to avoid LibSass crash on `hsl(var(--))`.

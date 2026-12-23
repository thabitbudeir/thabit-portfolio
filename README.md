# Thabit Budeir — Portfolio

Personal site of Thabit Budeir, built with Flutter Web.

## The idea
The brand began as a handwritten signature, so the whole site is made of its ink. About 5,200 drops write the name, turn into the monogram, a phone and a neural network as you scroll, then flood the screen and hand over to the projects.

## What is on the page
- **Opening scene**: scroll-driven particle morph that parts around the pointer.
- **Work**: every project fills the screen in its own colours and has its own case study page. An index at the top jumps to any of them.
- **Decision engine**: the TOPSIS ranking used in AURIX, running live with adjustable weights.
- **Skills**: choose a project to see its tools, or a tool to see its projects.
- **Path and certificates**: a drawn timeline and the original certificates.
- **Identity**: drag from signature to logo.
- **Contact**: a sheet the visitor can sign.
- **Command menu** (Ctrl K), quick summary for recruiters, light and dark themes, English, Arabic (RTL) and German, reduced-motion support.

## Project structure
- `lib/core/ink`: particle field, flood shader wrapper, page transition.
- `lib/core/scroll`: smooth wheel scrolling, pinned scenes, scroll tracking.
- `lib/core/widgets`: dock, command menu, buttons, screen wall, lightbox.
- `lib/data`: projects, their colours and screens, skills, path, certificates, TOPSIS.
- `lib/pages`: home sections, case study, identity.
- `shaders/ink_flood.frag`: ink soaking into paper.
- `assets/ink/shapes.bin`: point clouds sampled from the brand artwork.
- `assets/brand`: the TB mark as SVG and PNG, for use outside the site.
- `assets/shots`: WebP copies of the images in `assets/designs` and `assets/certificates`, plus screens of the four GAPAR platforms taken locally with invented data; only these ship with the site.

## Getting Started

### Prerequisites
- Flutter SDK (Channel Stable)
- Dart SDK

### Running Locally
```bash
flutter pub get
flutter run -d chrome
```

### Build for Web
```bash
flutter build web --release --base-href "/"
```

## Security & Maintenance
- **Secrets Management**: No API keys or signing secrets are committed to version control.
- **Android Release**: Configured for secure release signing using `key.properties`.

## Author
**Thabit Budeir**  
Flutter Developer & AI Engineering Student

---
*Built with intent by Thabit Budeir.*

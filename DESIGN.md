# WashMate Design Direction

## Identity

WashMate is a friendly, practical laundry service for everyday use. The visual identity comes from the existing blue washer-and-hanger logo: fresh, clear, and easy to approach. Keep the service and its next action at the center of each screen.

**Design dials:** ENERGY 2 · RHYTHM 2 · MOTION 1

- **Energy 2:** approachable and useful, with color concentrated on actions and important service moments.
- **Rhythm 2:** group related information, then give clear space between steps, sections, and decisions.
- **Motion 1:** use brief transitions to confirm a tap or selection. Keep the interface still otherwise.

## Visual language

- Use a light, calm canvas with white content surfaces and WashMate blue for key actions.
- Let laundry photography and real partner information provide texture. Do not add decorative grids, glows, or generic illustrations.
- Keep cards mostly flat. Use borders and spacing to separate content; reserve shadows for surfaces that need clear elevation.
- Use the washer-and-hanger logo as the brand mark. Do not stretch, recolor, or add effects to it.

## Color tokens

| Token | Value | Use |
| --- | --- | --- |
| Primary | `#2491CB` | Brand actions, focus indicators, and meaningful icons. |
| Secondary | `#186993` | Darker blue surfaces and small text or icons that need stronger contrast. |
| Ink | `#1B262C` | Headings and primary text. |
| Text | `#333333` | Body text. |
| Muted text | `#828282` | Supporting text and hints. Check contrast at the rendered size. |
| Canvas | `#F7F9FC` | Default screen background from `AppTheme`. |
| Soft blue | `#EAF4FF` | Quiet highlights and supporting callouts. |
| Surface | `#FFFFFF` | Cards, dialogs, and input backgrounds. |

Status colors are semantic: success `#27AE60`, warning `#F2994A`, and error `#EB5757`. Pair each status color with a text label or icon; do not rely on color alone.

Use white text on blue only when the combination meets WCAG AA contrast. For small labels on light surfaces, prefer the darker secondary blue. Avoid adding more accent colors unless a feature needs a distinct, named state.

## Typography

Use **Nunito Sans** for app text. The theme defines these starting sizes:

| Role | Size | Weight |
| --- | ---: | ---: |
| Large heading | 28 px | 900 |
| Section heading | 22 px | 800 |
| Screen or card title | 18 px | 700–800 |
| Body | 14 px | 400–700 |
| Supporting text | 12 px | 400–600 |

Keep headings short and sentence case. `TitanOne` is bundled but not currently used; reserve it for a small brand accent if a screen has a clear reason for it. Do not use it for body copy or long labels.

## Layout and components

- Design for narrow phone screens first. Respect safe areas, keyboard insets, and system text scaling.
- Use a spacing rhythm based on 8 px: 8, 12, 16, 20, and 24 px. Use 16–20 px page gutters on phones.
- Use 12 px corners for buttons and inputs, 16 px for cards, and 20 px for large promotional panels. Avoid making every control pill-shaped.
- Inputs use a light fill, a visible label or clear hint, and a 1.5 px primary focus border.
- Primary buttons use a clear verb and a comfortable tap area. Provide visible pressed, disabled, and focus states.
- Keep the five-item bottom navigation legible above the device safe area. Show both an icon and a text label for each destination.
- Use the existing logo at `assets/images/washmate_logo.jpeg`. Laundry and partner imagery must come from real app data, with a stable placeholder when an image is missing.

## Content and states

Write short, useful English labels to match the current app. Prefer direct actions such as “Find your laundry” and “View all”. Avoid broad service promises, invented reviews, sample partner names, and unverified prices or distances.

Every data-driven screen should distinguish loading, empty, and error states. Empty states should say what is missing; error states should explain what failed and offer a retry when one exists. Do not fill the interface with fabricated data.

## Motion and accessibility

- Keep interaction transitions around 150–200 ms. Do not use looping or ambient animation.
- Support reduced motion where animation is added.
- Maintain WCAG AA contrast for text, visible keyboard focus, semantic labels, and usable tap targets.
- Never use color as the only signal for open/closed, payment, or order status.

## Source files

The current color and theme foundations live in `lib/core/constants/app_colors.dart` and `lib/core/theme/app_theme.dart`. Prefer those values when building screens. A few screens still define colors directly; when consolidating them, keep the rendered design consistent with this direction.

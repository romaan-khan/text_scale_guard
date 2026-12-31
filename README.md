# text_scale_guard

[![pub package](https://img.shields.io/pub/v/text_scale_guard.svg)](https://pub.dev/packages/text_scale_guard) [![pub points](https://img.shields.io/pub/points/text_scale_guard)](https://pub.dev/packages/text_scale_guard/score) [![likes](https://img.shields.io/pub/likes/text_scale_guard)](https://pub.dev/packages/text_scale_guard)

**Layouts that survive 130–200% system text scaling.**

## Why

Users who enlarge system fonts are exactly the users who need your app most — and exactly the ones who see overflowing rows, clipped buttons and broken cards. Clamping text scale to 1.0 fixes the layout but breaks accessibility.

## Features

- `TextScaleGuard` caps runaway scaling (default 2.0) while respecting the user's preference below the cap
- `AdaptiveRow` automatically stacks into a column at large scales / narrow widths
- `riskForScale` classifies normal / large / extreme so you can branch layouts deliberately
- `adaptiveSpacing` grows spacing gently instead of linearly exploding
- `shouldStack` pure helper — unit-test your breakpoints
- Zero dependencies beyond Flutter

## Installation

```yaml
dependencies:
  text_scale_guard: ^0.1.1
```

```bash
flutter pub add text_scale_guard
```

## Usage

```dart
import 'package:flutter/material.dart';
import 'package:text_scale_guard/text_scale_guard.dart';

void main() => runApp(
  const TextScaleGuard( // caps at 2.0x, respects anything below
    maxScale: 2.0,
    child: MyApp(),
  ),
);

// Inside a screen: side-by-side normally, stacked at large text
AdaptiveRow(
  spacing: 12,
  children: [
    ElevatedButton(onPressed: save, child: const Text('Save')),
    OutlinedButton(onPressed: cancel, child: const Text('Cancel')),
  ],
)

// Branch deliberately
final scale = MediaQuery.textScalerOf(context).scale(1);
if (riskForScale(scale) == TextScaleRisk.extreme) { /* compact layout */ }
```

## API

| API | Description |
| --- | --- |
| `TextScaleGuard` | `child`, `maxScale` (default 2.0); rewrites `MediaQuery.textScaler` only above the cap |
| `AdaptiveRow` | `children`, `spacing`; row → stacked column when needed |
| `riskForScale(scale)` | `normal` <1.3, `large` ≥1.3, `extreme` ≥1.8 |
| `adaptiveSpacing(base, scale)` | Spacing that grows at half the text-scale rate, capped |
| `shouldStack(scale, width)` | True at scale ≥1.6 or width below breakpoint (600) |

## How it works

Reads `MediaQuery.textScaler` — the modern replacement for the deprecated `textScaleFactor` — and only overrides it when the user scale exceeds your cap. Stacking decisions are pure functions of scale + width, so they are deterministic and testable.

## Example

See [`example/example.dart`](example/example.dart) for a runnable minimal example.

## Contributing

Issues and pull requests are welcome on [GitHub](https://github.com/romaan-khan/text_scale_guard).

## License

MIT © Romaan Ahmad Khan

# App icons

The launcher artwork is the supplied STELLAVIA purple symbol, stored in `source.svg`.

Regenerate on macOS from `fundex/`:

```sh
rtk proxy swift tool/app_icon/generate.swift
```

- iOS: regenerate every filename in the existing AppIcon Contents.json. White RGB background without alpha; includes the 1024 px marketing icon.
- Android: replace mdpi–xxxhdpi launcher PNGs (48–192 px). API 26+ resolves the same `@mipmap/ic_launcher` name to an adaptive icon with a white background and transparent foregrounds (108–432 px).
- Preserve the logo proportions. The SVG is centered with its original padding on iOS and legacy Android. Adaptive foregrounds use 75% of the canvas height, leaving the visible symbol at 50% for launcher masking and motion.
- Do not pre-round iOS corners; the operating system applies the mask.

Validation: checked every catalog entry's pixel dimensions, RGB/no-alpha iOS output, and all Android PNG dimensions/alpha channels. Device launcher appearance requires rebuilding/reinstalling the app; hot reload does not replace launcher icons.

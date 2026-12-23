# App icons

Use `pearl.png` (1254 × 1254) directly as the approved master. Scale the full image without cropping, compositing or changing the shadows. The relief files are references only.

Regenerate on macOS from `fundex/`:

```sh
rtk proxy swift tool/app_icon/generate.swift
```

- iOS uses opaque RGB icons for every catalog size including 1024 px.
- Android legacy icons use the full image at 48–192 px.
- Android adaptive icons center the full image in the 72 dp viewport of a
  108 dp layer (108–432 px). Only the outer padding is transparent.
  The launcher applies its own mask.

Rebuild and reinstall to see launcher changes. Hot reload does not update icons.

# StellaVia app icons

The purple gradient design uses the vector mark in `source.svg`. The Swift
generator renders the mark in white with a soft shadow, over a purple gradient
with an upper-left highlight. The mark occupies 64.5% of the visible height.
The pearl and relief images are historical references only.

Regenerate on macOS from `fundex/` with:

```sh
rtk proxy swift tool/app_icon/generate.swift
```

- iOS uses opaque full-bleed RGB icons for every catalog size including 1024 px.
- Android legacy icons use the full tile at 48–192 px.
- Android adaptive icons use a full-bleed gradient background and a transparent
  foreground containing the white mark and shadow. The visible 72 dp viewport
  is centered on a 108 dp layer. The launcher applies the final mask.

Rebuild and reinstall to see launcher changes. Hot reload does not update icons.

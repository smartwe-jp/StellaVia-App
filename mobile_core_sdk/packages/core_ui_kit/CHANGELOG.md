# Changelog

All notable changes to `core_ui_kit` are documented in this file.

## [Unreleased]

### Changed

- AppMemoryPdfView displays signature annotations from PDF bytes on iOS and Android. On iOS it checks for a visible page if PDFKit finishes before the render callback is attached.

### Added

- iOS-oriented light/dark `AppThemeFactory` with shared typography and color tokens.
- Reusable `AppDialogs.showAdaptiveAlert` and `AppBottomSheet.showAdaptive` helpers.
- Expanded UI tokens for spacing and corner radius standards.

## [0.1.0] - 2026-02-20

### Added

- Initial UI token exports.

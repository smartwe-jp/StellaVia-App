# Clean + Riverpod Template (V2)

This folder contains deliverables for the new company template strategy:

1. `fundex` (directory: `fundex`): business app repository scaffold (Clean Architecture + Riverpod).
2. `mobile_core_sdk`: reusable core plugin repository scaffold (independent Git + versioned packages).
3. `core_network` token refresh interceptor draft with tests.

The scaffolds are intentionally minimal but runnable as a starting point for migration from the legacy GetX codebase.

## Tooling baseline

- Flutter: `3.41.4`
- Dart: `3.11.0`
- Version manager: `fvm`

Use `fvm` prefix for all Flutter/Dart commands in both repos.

## Long-running project workflow

- Codex/task rules: `AGENTS.md`
- AI project control memory: `docs/ai-project-control.md`
- Hotel booking roadmap: `docs/hotel-booking-roadmap.md`
- Release/CI flow: `docs/github-actions-release-flow.md`

## macOS 保守清理

结束当前工程的调试和构建后，在 Finder 双击根目录的 `clean_build.command` 即可直接清理。需要 Python 3 和 Git。也可在仓库根目录运行 `./clean_build.command --dry-run` 预览，去掉 `--dry-run` 执行。

仅清理 `fundex/build/` 和 `fundex/.dart_tool/flutter_build/`。完整保留 `build/app/outputs/`、`build/ios/ipa/`、`build/ios/archive/`，另按扩展名保留 APK、AAB、IPA、xcarchive、ZIP 等文件和归档，并在清理前后校验 SHA-256。其他临时产物会直接删除，不经过废纸篓。清理期间请勿启动新构建。

import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import clean_build


class CleanBuildTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name).resolve()
        root = patch.object(clean_build, "ROOT", self.root)
        root.start()
        self.addCleanup(root.stop)
        subprocess.run(["git", "init", "-q"], cwd=self.root, check=True)
        (self.root / "pubspec.yaml").write_text("name: fundex\n")
        self.cache = self.write("build/app/intermediates/cache.bin")

    def write(self, name):
        path = self.root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(name)
        return path

    def test_preview_clean_and_repeat(self):
        saved = ["build/app/outputs/mapping.txt", "build/ios/archive/report",
                 "build/ios/ipa/export.plist", "build/other/App.xcarchive/data",
                 "build/tmp/app.APK", "build/tmp/app.aab", "build/tmp/app.ipa",
                 ".dart_tool/flutter_build/foo/symbols.zip", ".dart_tool/package_config.json",
                 "ios/Pods/lib", "lib/main.dart"]
        for name in saved:
            self.write(name)
        dart = self.write(".dart_tool/flutter_build/foo/cache.dill")
        (self.root / "build/link").symlink_to(self.root / "lib")
        clean_build.clean(True)
        self.assertTrue(self.cache.exists() and dart.exists())
        with patch.object(clean_build, "check_idle"):
            clean_build.clean(False)
            clean_build.clean(False)
        self.assertFalse(self.cache.exists() or dart.exists())
        for name in saved:
            self.assertEqual((self.root / name).read_text(), name)

    def test_reject_linked_target_and_tracked_file(self):
        link = self.root / ".dart_tool"
        link.symlink_to(self.root / "build")
        with self.assertRaisesRegex(RuntimeError, "符号链接"):
            clean_build.clean(False)
        link.unlink()
        subprocess.run(["git", "add", "-f", str(self.cache)], cwd=self.root, check=True)
        with self.assertRaisesRegex(RuntimeError, "Git"):
            clean_build.clean(False)
        self.assertTrue(self.cache.exists())

    def test_busy_project(self):
        with patch.object(clean_build.subprocess, "check_output",
                          return_value="123 dart flutter_tools.snapshot run --machine"), \
             patch.object(clean_build, "working_directories", return_value=[self.root]):
            with self.assertRaisesRegex(RuntimeError, "PID 123"):
                clean_build.check_idle()

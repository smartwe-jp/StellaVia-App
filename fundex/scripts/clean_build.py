"""清理 Fundex 构建缓存，保留安装包和归档。"""
import argparse
import hashlib
import os
from pathlib import Path
import subprocess
import sys

from ios_debug_cleanup import working_directories

ROOT = Path(__file__).resolve().parents[1]
TARGETS = ("build", ".dart_tool/flutter_build")
OUTPUTS = {"build/app/outputs", "build/ios/archive", "build/ios/ipa"}
KEEP = {".apk", ".apks", ".aab", ".ipa", ".xcarchive", ".dmg", ".pkg",
        ".zip", ".tar", ".gz", ".tgz", ".bz2", ".xz", ".zst", ".7z", ".rar",
        ".jks", ".keystore", ".p12", ".mobileprovision", ".dsym"}


def check_idle():
    rows = subprocess.check_output(
        ["/bin/ps", "-ww", "-U", str(os.getuid()), "-o", "pid=,command="],
        text=True, errors="replace")
    for row in rows.splitlines():
        pid, command = row.split(None, 1)
        args = command.split()
        flutter = ("flutter_tools.snapshot" in command and
                   {"run", "attach", "build", "test", "assemble"}.intersection(args))
        if not (flutter or Path(args[0]).name == "xcodebuild" or
                "org.gradle.wrapper.GradleWrapperMain" in args):
            continue
        paths = working_directories(pid)
        if not paths or any(p == ROOT or ROOT in p.parents for p in paths):
            raise RuntimeError(f"检测到可能正在运行的调试或构建任务 (PID {pid})，请结束后重试。")


def fingerprint(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.digest()


def scan(dry_run):
    # Plan individual removals in postorder. Never recursively delete an
    # uninspected directory or follow a link into another workspace.
    remove, saved = [], {}
    size = 0

    def visit(path, protected=False):
        nonlocal size
        relative = path.relative_to(ROOT).as_posix()
        protected = protected or relative in OUTPUTS or path.suffix.lower() in KEEP
        if path.is_symlink():
            if protected:
                saved[path] = os.readlink(path)
                return True
        elif path.is_dir():
            if path.is_mount():
                raise RuntimeError(f"跳过清理，目录是挂载点 {relative}")
            retained = protected
            for child in path.iterdir():
                if visit(child, protected):
                    retained = True
            if retained:
                saved[path] = None
                return True
        elif protected:
            saved[path] = None if dry_run else fingerprint(path)
            return True
        remove.append(path)
        size += path.lstat().st_blocks * 512
        return False

    for name in TARGETS:
        path = ROOT / name
        if path.resolve() != path:
            raise RuntimeError(f"清理路径含符号链接，已停止 {name}")
        if path.exists():
            visit(path)
    return remove, saved, size


def clean(dry_run):
    if not (ROOT / "pubspec.yaml").read_text().startswith("name: fundex\n"):
        raise RuntimeError("无法确认 Fundex 工程目录。")
    tracked = subprocess.check_output(["git", "ls-files", "--", *TARGETS], cwd=ROOT)
    if tracked:
        raise RuntimeError("清理范围内有 Git 已跟踪文件，已停止。")
    print("正在检查 build 和 .dart_tool/flutter_build …", flush=True)
    remove, saved, size = scan(dry_run)
    print(f"预计可清理 {size / 1024**3:.2f} GiB，保留 {len(saved)} 个文件及目录。")
    if dry_run:
        print("仅预览，未删除文件。")
        return
    if remove:
        check_idle()
        for path in remove:
            if path.is_symlink() or not path.is_dir():
                path.unlink()
            else:
                path.rmdir()
    if scan(False)[1] != saved:
        raise RuntimeError("保留文件校验不一致，请检查构建目录。")
    print("清理完成，保留文件 SHA-256 校验通过。")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="仅预览占用")
    try:
        clean(parser.parse_args().dry_run)
    except (OSError, RuntimeError, subprocess.CalledProcessError) as error:
        sys.exit(f"清理未完成：{error}")

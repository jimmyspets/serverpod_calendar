"""Build two distinct synthetic timezone identities in isolated package roots."""

import json
from pathlib import Path
import shutil
import subprocess
from urllib.parse import urljoin


ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / ".local" / "timezone-activation-artifacts"
CORE_LIB = ROOT / "packages" / "serverpod_calendar_core" / "lib"
IDENTITY_TOOL = (
    ROOT / "packages" / "serverpod_calendar" / "serverpod_calendar_server"
    / "tool" / "timezone_compiled_identity.dart"
)


def compile_identity(dart, label):
    directory = OUTPUT / label
    package = directory / "serverpod_calendar_core"
    shutil.copytree(CORE_LIB, package / "lib", dirs_exist_ok=True)
    shutil.copyfile(
        directory / "bounded_timezone_data.dart",
        package / "lib" / "src" / "bounded_timezone_data.dart",
    )
    source_config = ROOT / ".dart_tool" / "package_config.json"
    packages = json.loads(source_config.read_text(encoding="utf-8"))
    for entry in packages["packages"]:
        entry["rootUri"] = (
            package.as_uri() + "/"
            if entry["name"] == "serverpod_calendar_core"
            else urljoin(source_config.as_uri(), entry["rootUri"])
        )
    package_config = directory / "package_config.json"
    package_config.write_text(json.dumps(packages), encoding="utf-8")
    bundle = directory / "compiled_timezone_identity.dill"
    subprocess.run(
        [dart, "compile", "kernel", f"--packages={package_config}", str(IDENTITY_TOOL), "-o", str(bundle)],
        cwd=ROOT, check=True, timeout=180,
    )
    report = json.loads(subprocess.check_output([dart, str(bundle)], cwd=ROOT, text=True, timeout=30))
    expected = json.loads((directory / "toolchain.json").read_text(encoding="utf-8"))["timezone"]
    if (report["iana"], report["sha256"], report["profile"]) != (
        expected["iana"], expected["tzfSha256"], expected["profile"]
    ):
        raise RuntimeError(f"The compiled {label} identity does not match the reviewed manifest.")
    return report


def main():
    dart = shutil.which("dart")
    if dart is None:
        raise RuntimeError("The pinned Dart toolchain must be available on PATH.")
    subprocess.run([dart, "run", "packages/serverpod_calendar_core/tool/timezone_rehearsal_artifacts.dart"], cwd=ROOT, check=True, timeout=120)
    old, candidate = [compile_identity(dart, label) for label in ("old", "candidate")]
    if old["sha256"] == candidate["sha256"] or old["occurrenceIdentity"] == candidate["occurrenceIdentity"]:
        raise RuntimeError("The rehearsal builds must have distinct compiled timezone identities.")
    print("PASS: both compiled rehearsal builds match their distinct synthetic artifacts.")


if __name__ == "__main__":
    main()

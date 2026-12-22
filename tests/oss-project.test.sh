#!/usr/bin/env bash
# Exercise the reference as data. The fixtures need only the runtime used by
# ytstack-check. Never install a workflow or publish a package from this test.
set -eu
root="$(cd "$(dirname "$0")/.." && pwd -P)"
python3 - "$root/skills/oss-project" <<'PY'
from pathlib import Path
import re
import sys

skill = Path(sys.argv[1])
templates = skill / "templates"
guide = (skill / "SKILL.md").read_text()
readme = (templates / "README.md.tmpl").read_text()

# A private app with public binaries, an existing OSS project and an internal
# tool use the same entry point without inheriting an npm or license promise.
for name, install, rights in (
    ("Desktop", "Get the published installer.", "License decision pending."),
    ("Library", "python -m pip install example", "Apache-2.0. See [LICENSE](LICENSE)."),
    ("Team tool", "Build with cargo build.", "Internal use only."),
):
    fields = dict(PROJECT_NAME=name, SHORT_DESCRIPTION="Example project", INSTALL=install,
                  QUICK_START="Run the documented example.", EXPECTED_RESULT="One line of output.",
                  REQUIREMENTS="See runtime notes.", SUPPORT="Contact maintainers privately.",
                  CONTRIBUTING="Read the existing contribution guide.", LICENSE_STATUS=rights)
    result = re.sub(r"\{\{([A-Z_]+)\}\}", lambda m: fields[m[1]], readme)
    assert "{{" not in result and name in result and install in result and rights in result
    assert "npmjs.com" not in result and "img.shields.io" not in result
    assert ("[LICENSE]" in result) == (name == "Library")
    assert "MIT" not in result

refs = set(re.findall(r"\]\((templates/[^)]+)\)", guide))
actual = {path.relative_to(skill).as_posix() for path in templates.rglob("*") if path.is_file()}
assert refs == actual, refs ^ actual

for name in ('ci.yml', 'release.yml'):
    path = templates / '.github/workflows' / name
    data = path.read_text()
    assert "contents: read" in data and ": write" not in data, path
    assert "persist-credentials: false" in data, path
    assert "pull_request_target" not in data and "secrets." not in data, path
    for use in re.findall(r"uses:\s*(\S+)", data):
        assert re.fullmatch(r"[\w./-]+@[0-9a-f]{40}", use), use
    if path.name == "release.yml":
        assert "workflow_dispatch:" in data and "push:" not in data
        assert "--dry-run" in data and "publish " not in data
    elif path.name == "ci.yml":
        assert re.search(r"^\s*(?:- )?run: pnpm (?:run )?test\s*$", data, re.M)

print("OSS templates render for three distribution models and default to read-only checks")
PY

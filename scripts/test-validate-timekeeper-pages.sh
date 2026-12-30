#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
VALIDATOR="$SCRIPT_DIR/validate-timekeeper-pages.sh"
POLICY="$REPO_ROOT/docs/timekeeper"

python3 - "$VALIDATOR" "$POLICY" <<'PY'
from pathlib import Path
from shutil import copytree
from subprocess import run
from tempfile import TemporaryDirectory
import re
import sys

validator, policy = sys.argv[1:]
cases = [
    ('index.html', 'shar', 'other', 'missing policy text: shar'),
    ('index.html', 'collect', 'other', 'missing policy text: collect'),
    ('zh-cn.html', '收集', '其他', 'missing policy text: 收集'),
    ('zh-cn.html', '分享', '其他', 'missing policy text: 分享'),
    ('en.html', 'url=\\./', 'url=zh-cn.html', 'unexpected redirect'),
    ('en.html', '<a href="\\./">read', '<a href="zh-cn.html">read', 'manual link'),
    ('en.html', 'retention', 'other', 'missing policy text: retention'),
    ('index.html', '</head>', '<meta http-equiv="refresh" content="0; url=./"></head>', 'unexpected redirect'),
]

# Positive control: an unrelated error in the existing pages must not make the
# negative tests pass. Mutate only the isolated copy and check each reason.
run(['bash', validator, policy], check=True)
with TemporaryDirectory(prefix='timekeeper-policy-test-') as temp:
    fixture = copytree(policy, Path(temp) / 'timekeeper')
    for name, pattern, replacement, reason in cases:
        page = fixture / name
        original = page.read_text(encoding='utf-8')
        modified, count = re.subn(pattern, replacement, original, flags=re.I)
        if not count:
            raise SystemExit(f'Test fixture no longer matches {name}: {pattern}')
        page.write_text(modified, encoding='utf-8')
        result = run(['bash', validator, fixture], capture_output=True, text=True)
        if not result.returncode or name not in result.stderr or reason not in result.stderr:
            raise SystemExit(f'Expected rejection for {name}: {reason}; got {result.stderr}')
        page.write_text(original, encoding='utf-8')

print(f'All {len(cases)} invalid Timekeeper fixtures were rejected for the expected reasons.')
PY

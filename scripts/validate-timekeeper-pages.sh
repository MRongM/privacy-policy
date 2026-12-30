#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
POLICY_ROOT="${1:-$REPO_ROOT/docs/timekeeper}"
CANONICAL_URL='https://privacy-policy.328064.xyz/timekeeper/'

fail() {
    printf 'Timekeeper privacy page validation failed: %s\n' "$1" >&2
    exit 1
}

required_pages=(index.html en.html zh-cn.html)
required_links=("./" zh-cn.html)

cname_path="$REPO_ROOT/docs/CNAME"
[[ -s "$cname_path" ]] || fail "missing $cname_path"
[[ "$(tr -d '\r\n' < "$cname_path")" == "privacy-policy.328064.xyz" ]] ||
    fail "CNAME does not contain the canonical custom domain"
[[ -f "$REPO_ROOT/docs/.nojekyll" ]] || fail "missing $REPO_ROOT/docs/.nojekyll"
[[ -s "$REPO_ROOT/docs/index.html" ]] || fail "missing $REPO_ROOT/docs/index.html"
rg -Fq 'href="timekeeper/"' "$REPO_ROOT/docs/index.html" ||
    fail "site index does not link to the Timekeeper policy"

for name in "${required_pages[@]}"; do
    page="$POLICY_ROOT/$name"
    [[ -s "$page" ]] || fail "missing $page"

    rg -q 'MRongM' "$page" || fail "$name does not identify MRongM"
    rg -q 'jiangisright@gmail\.com' "$page" || fail "$name does not include the privacy contact"
    rg -q '2026-08-03' "$page" || fail "$name does not include the effective date"

    for link in "${required_links[@]}"; do
        rg -Fq "href=\"$link\"" "$page" || fail "$name does not link to $link"
    done

    if rg -qi 'TBD|TODO|\[Insert|example\.com' "$page"; then
        fail "$name contains unfinished or example content"
    fi
done

[[ -s "$POLICY_ROOT/privacy.css" ]] || fail "missing $POLICY_ROOT/privacy.css"
rg -Fq "<link rel=\"canonical\" href=\"$CANONICAL_URL\"" \
    "$POLICY_ROOT/index.html" || fail "index.html does not declare the canonical URL"

# en.html is a legacy redirect with a summary, not a third full policy. Verify
# its destination and manual fallback before checking the actual policy text.
python3 - "$POLICY_ROOT" "$CANONICAL_URL" <<'PY'
from html.parser import HTMLParser
from pathlib import Path
import sys

root, base = Path(sys.argv[1]), sys.argv[2]


class Policy(HTMLParser):
    def __init__(self, name):
        super().__init__()
        self.name = name
        self.canonical = []
        self.refresh = []
        self.lang = None
        self.in_main = self.in_nav = self.fallback = False
        self.body = []
        self.feed((root / name).read_text(encoding='utf-8'))
        self.close()

    def require(self, condition, message):
        if not condition:
            raise SystemExit(f'Timekeeper privacy page validation failed: {self.name} {message}')

    def handle_starttag(self, tag, attrs):
        data = dict(attrs)
        self.require(tag not in ('base', 'script'), 'must not override the static route')
        if tag == 'html':
            self.lang = data.get('lang')
        elif tag == 'link' and 'canonical' in (data.get('rel') or '').lower().split():
            self.canonical.append(data.get('href'))
        elif tag == 'meta' and (data.get('http-equiv') or '').lower() == 'refresh':
            self.refresh.append(data.get('content'))
        elif tag == 'main':
            self.in_main = True
        elif tag == 'nav':
            self.in_nav = True
        elif tag == 'a' and self.in_main and not self.in_nav and data.get('href') == './':
            self.fallback = True

    def handle_endtag(self, tag):
        if tag == 'main':
            self.in_main = False
        elif tag == 'nav':
            self.in_nav = False

    def handle_data(self, data):
        if self.in_main and not self.in_nav:
            self.body.append(data.lower())


english = Policy('index.html')
chinese = Policy('zh-cn.html')
legacy = Policy('en.html')
for page, lang, canonical in [(english, 'en', base), (chinese, 'zh-Hans', base + 'zh-cn.html'), (legacy, 'en', base)]:
    page.require(page.lang == lang and page.canonical == [canonical], 'has the wrong language or canonical URL')
    page.require(page.refresh == (['0; url=./'] if page is legacy else []), 'has a missing or unexpected redirect')
legacy.require(legacy.fallback, 'needs a manual link to the English policy')

for page, terms in [(english, ('collect', 'shar', 'retention', 'delet')),
                    (chinese, ('收集', '分享', '保留', '删除')),
                    (legacy, ('shar', 'retention', 'delet'))]:
    text = ' '.join(page.body)
    for term in terms:
        page.require(term in text, f'missing policy text: {term}')
PY

printf 'Validated both Timekeeper privacy policies and the legacy English redirect.\n'

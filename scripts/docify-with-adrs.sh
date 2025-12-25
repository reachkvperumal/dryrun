#!/usr/bin/env bash
set -euo pipefail

# Safe wrapper around `calm docify` that also injects ADR pages into the generated Docusaurus site.
#
# Usage:
#   ./scripts/docify-with-adrs.sh [architecture.json] [output-dir]
#
# Defaults:
#   architecture.json = passkey-auth.calm.json
#   output-dir        = docify-out

ARCH_FILE="${1:-passkey-auth.calm.json}"
OUT_DIR="${2:-docify-out}"

if [[ ! -f "$ARCH_FILE" ]]; then
  echo "ERROR: architecture file not found: $ARCH_FILE" >&2
  exit 1
fi

# Safety: refuse to delete dangerous paths.
if [[ -z "$OUT_DIR" || "$OUT_DIR" == "." || "$OUT_DIR" == ".." || "$OUT_DIR" == "/" ]]; then
  echo "ERROR: Refusing to use unsafe output directory: '$OUT_DIR'" >&2
  exit 1
fi

# Safety: only allow output under the current working directory.
ABS_OUT_DIR="$(cd "$(dirname "$OUT_DIR")" 2>/dev/null && pwd)/$(basename "$OUT_DIR")"
ABS_PWD="$(pwd)"
if [[ "$ABS_OUT_DIR" != "$ABS_PWD"/* ]]; then
  echo "ERROR: Output directory must be inside the current directory." >&2
  echo "  PWD:      $ABS_PWD" >&2
  echo "  OUT_DIR:  $ABS_OUT_DIR" >&2
  exit 1
fi

# Safety: strongly recommend the conventional folder name.
# Allow a small whitelist of dedicated output dirs.
OUT_BASENAME="$(basename "$OUT_DIR")"
if [[ "$OUT_BASENAME" != "docify-out" && "$OUT_BASENAME" != "website" ]]; then
  echo "ERROR: Refusing output dir name '$OUT_BASENAME'. Use 'docify-out' or 'website' (or edit script)." >&2
  exit 1
fi

# Generate docify output. Let docify clear its own output directory.
# If a URL mapping file exists, use it to resolve control requirement URLs (avoids HTTP 404 noise).
DOCIFY_ARGS=(docify -a "$ARCH_FILE" -o "$OUT_DIR" --clear-output-directory)
if [[ -f "url-mapping.json" ]]; then
  DOCIFY_ARGS+=( -u "url-mapping.json" )
fi

calm "${DOCIFY_ARGS[@]}"

# Inject ADR markdown files as Docusaurus docs (if present)
if compgen -G "adrs/*.md" > /dev/null; then
  mkdir -p "$OUT_DIR/docs/adrs"
  cp -f adrs/*.md "$OUT_DIR/docs/adrs/"

  # Build ADR index + sidebar + homepage section from whatever is in docs/adrs/*.md
  node - "$OUT_DIR" <<'NODE'
const fs = require('fs');
const path = require('path');

const outDir = process.argv[2];

const docsDir = path.join(outDir, 'docs');
const adrsDir = path.join(docsDir, 'adrs');
const siteIndexPath = path.join(docsDir, 'index.md');
const adrsIndexPath = path.join(adrsDir, 'index.md');
const sidebarsPath = path.join(outDir, 'sidebars.js');

const adrFiles = fs
  .readdirSync(adrsDir)
  .filter((name) => name.toLowerCase().endsWith('.md'))
  .filter((name) => name.toLowerCase() !== 'index.md')
  .sort((a, b) => a.localeCompare(b, 'en'));

const adrs = adrFiles.map((fileName) => {
  const filePath = path.join(adrsDir, fileName);
  const base = path.basename(fileName, '.md');
  const docId = `adrs/${base}`;
  const content = fs.readFileSync(filePath, 'utf8');
  const firstHeading = content
    .split(/\r?\n/)
    .find((line) => line.trim().startsWith('# '));
  const title = firstHeading ? firstHeading.replace(/^#\s+/, '').trim() : base;
  return { base, docId, title };
});

// 1) Generate docs/adrs/index.md with links that work in Docusaurus
const adrsIndexMd = [
  '---',
  'title: Architecture Decision Records',
  'sidebar_position: 1',
  '---',
  '',
  '# Architecture Decision Records',
  '',
  ...adrs.map((a) => `- [${a.title}](${a.base})`),
  ''
].join('\n');
fs.writeFileSync(adrsIndexPath, adrsIndexMd);

// 2) Inject an ADR section into docs/index.md (use Docusaurus doc routes)
let siteIndex = fs.readFileSync(siteIndexPath, 'utf8');

// If docify already created an ADR section, leave it alone.
const hasAdrSection = /\n##\s+ADR(s)?\b/i.test(siteIndex);

if (!hasAdrSection) {
  const adrSection = [
    '',
    '## ADRs',
    '- [Architecture Decision Records](adrs/index)',
    ...adrs.map((a) => `- [${a.title}](${a.docId})`),
    ''
  ].join('\n');

  if (siteIndex.includes('\n## Controls\n')) {
    siteIndex = siteIndex.replace('\n## Controls\n', adrSection + '\n## Controls\n');
  } else {
    siteIndex += adrSection;
  }
  fs.writeFileSync(siteIndexPath, siteIndex);
}

// 3) Update sidebars.js with ADR category
let sidebars = fs.readFileSync(sidebarsPath, 'utf8');

const adrItems = ['adrs/index', ...adrs.map((a) => a.docId)];
const adrCategory = [
  "        {",
  "            type: 'category',",
  "            label: 'ADRs',",
  "            items: [",
  ...adrItems.map((id) => `                '${id}',`),
  "            ],",
  "        },",
  ''
].join('\n');

// Replace existing ADR block if present, else insert before Flows
if (sidebars.includes("label: 'ADRs'")) {
  sidebars = sidebars.replace(
    /\s*\{\s*type:\s*'category',[\s\S]*?label:\s*'ADRs',[\s\S]*?\},\s*/m,
    '\n' + adrCategory
  );
} else {
  const insertBefore = "        {\n            type: 'category',\n            label: 'Flows',";
  if (!sidebars.includes(insertBefore)) {
    console.error('Could not find insertion point in sidebars.js');
    process.exit(1);
  }
  sidebars = sidebars.replace(insertBefore, adrCategory + insertBefore);
}

fs.writeFileSync(sidebarsPath, sidebars);
NODE
else
  echo "WARN: No ADR markdown files found under ./adrs; skipping ADR injection." >&2
fi

echo "Docify output written to: $OUT_DIR"
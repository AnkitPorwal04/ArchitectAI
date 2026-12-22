#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
temp="$(mktemp -d)"
trap 'rm -rf "$temp"' EXIT

cd "$root/packages/domain"
npm pack --ignore-scripts --json --pack-destination "$temp" > "$temp/pack.json"

node - "$temp/pack.json" <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const [packed] = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
const paths = packed.files.map(file => file.path);
for (const expected of ['package.json', 'README.md', 'LICENSE', 'dist/index.js', 'dist/index.d.ts']) {
  assert.ok(paths.includes(expected), 'Missing packaged file: ' + expected);
}
assert.ok(!paths.some(path => /(^|\/)(?:node_modules|src|\.env)(?:\/|$)|\.test\./.test(path)), 'Unexpected source, test or environment file');
assert.match(packed.filename, /^[a-zA-Z0-9_.-]+\.tgz$/);
NODE

filename="$(node -p 'JSON.parse(require("node:fs").readFileSync(process.argv[1], "utf8"))[0].filename' "$temp/pack.json")"
mkdir "$temp/consumer"
cd "$temp/consumer"
printf '{"name":"architectai-package-smoke","private":true}\n' > package.json
npm install --ignore-scripts --no-audit --no-fund --no-package-lock "$temp/$filename"

node <<'NODE'
const assert = require('node:assert/strict');
const { RequirementIntentSchema, WellKnownDimensions } = require('@architectai/domain');
const valid = RequirementIntentSchema.parse({ id: 'req-1', rawIntent: 'Bound a worker queue.' });
assert.deepEqual(valid.explicitConstraints, []);
assert.equal(WellKnownDimensions.BOUNDED_RESOURCE, 'bounded_resource');
assert.equal(RequirementIntentSchema.safeParse({ id: 'req-1', rawIntent: '' }).success, false);
NODE

cat > consumer.ts <<'TS'
import { RequirementIntentSchema, type RequirementIntent } from '@architectai/domain';
const intent: RequirementIntent = RequirementIntentSchema.parse({ id: 'req-1', rawIntent: 'Bound a worker queue.' });
console.log(intent.rawIntent);
TS

cd "$root"
pnpm exec tsc --noEmit --strict --skipLibCheck --module Node16 --moduleResolution Node16 --target ES2022 "$temp/consumer/consumer.ts"
echo "Standalone domain package verification passed (no publish)."

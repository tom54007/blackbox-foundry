#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
required_dirs=(demos content raw renders metrics)

for dir in "${required_dirs[@]}"; do
  if [[ ! -d "$repo_root/$dir" ]]; then
    echo "missing required directory: $dir" >&2
    exit 1
  fi
done

required_files=(
  demos/catalog.json
  demos/ep001-pet-clinic-ops-dashboard/docs/requirements.md
  demos/ep001-pet-clinic-ops-dashboard/docs/demo-script.md
  demos/ep001-pet-clinic-ops-dashboard/design/README.md
  demos/ep001-pet-clinic-ops-dashboard/design/PROMPTS.md
  demos/ep001-pet-clinic-ops-dashboard/design/01-operations-dashboard.png
  demos/ep001-pet-clinic-ops-dashboard/design/02-today-queue.png
  demos/ep001-pet-clinic-ops-dashboard/design/03-visit-workbench.png
  demos/ep001-pet-clinic-ops-dashboard/design/04-checkout.png
  demos/ep001-pet-clinic-ops-dashboard/design/05-inventory-alerts.png
  content/content_manifest.schema.json
  content/episodes/EP001/content_manifest.json
  metrics/episodes.csv
)

for file in "${required_files[@]}"; do
  if [[ ! -f "$repo_root/$file" ]]; then
    echo "missing required file: $file" >&2
    exit 1
  fi
done

json_files=(
  demos/catalog.json
  demos/catalog.schema.json
  content/content_manifest.schema.json
  content/episodes/EP001/content_manifest.json
)

for file in "${json_files[@]}"; do
  if ! jq empty "$repo_root/$file"; then
    echo "invalid JSON: $file" >&2
    exit 1
  fi
done

echo "repository structure OK"

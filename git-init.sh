#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Git Init (ghq)
# @raycast.mode fullOutput
# @raycast.packageName Developer Utils

# Optional parameters:
# @raycast.icon 📦
# @raycast.argument1 { "type": "text", "placeholder": "repo name" }
# @raycast.argument2 { "type": "dropdown", "placeholder": "Host / Org", "data": [{"title": "github.com/ikedaosushi", "value": "github.com/ikedaosushi"}, {"title": "github.com/personal", "value": "github.com/personal"}, {"title": "github.com/yutaro", "value": "github.com/yutaro"}, {"title": "github.com/aoi1", "value": "github.com/aoi1"}, {"title": "github.com/exelban", "value": "github.com/exelban"}, {"title": "github.com/lifull", "value": "github.com/lifull"}, {"title": "github.com/ml-pg-book", "value": "github.com/ml-pg-book"}, {"title": "github.com/mysource-inc", "value": "github.com/mysource-inc"}, {"title": "github.com/obra", "value": "github.com/obra"}, {"title": "github.com/ramencloud", "value": "github.com/ramencloud"}, {"title": "github.com/xuro-langchain", "value": "github.com/xuro-langchain"}, {"title": "ikedaosushi-github.com/ikedaosushi", "value": "ikedaosushi-github.com/ikedaosushi"}, {"title": "ikedaosushi-github.com/ini-inc", "value": "ikedaosushi-github.com/ini-inc"}, {"title": "ikedaosushi-github.com/figma", "value": "ikedaosushi-github.com/figma"}, {"title": "ikedaosushi-github.com/ikeda-family", "value": "ikedaosushi-github.com/ikeda-family"}, {"title": "ikedaosushi-github.com/kaizenplatform", "value": "ikedaosushi-github.com/kaizenplatform"}, {"title": "ikedaosushi-github.com/mysource-inc", "value": "ikedaosushi-github.com/mysource-inc"}, {"title": "ini.backlog.jp/avio", "value": "ini.backlog.jp/avio"}, {"title": "ini.backlog.jp/orbis", "value": "ini.backlog.jp/orbis"}, {"title": "ini.backlog.jp/MIELPARQUE_IN", "value": "ini.backlog.jp/MIELPARQUE_IN"}] }
# @raycast.argument3 { "type": "dropdown", "placeholder": "Initial commit?", "data": [{"title": "yes", "value": "yes"}, {"title": "no", "value": "no"}] }

# Documentation:
# @raycast.description Create a local Git repository under ghq root
# @raycast.author ikedaosushi

set -euo pipefail

# ─────────────────────────────────────────────
# Config
# ─────────────────────────────────────────────
GHQ_ROOT="$(ghq root)"
DEFAULT_BRANCH="main"

# ─────────────────────────────────────────────
# Parse arguments
# ─────────────────────────────────────────────
REPO="${1:?repo name is required}"
HOST_ORG="${2:?host/org is required}"
INITIAL_COMMIT="${3:-no}"

HOST="${HOST_ORG%%/*}"
OWNER="${HOST_ORG#*/}"

# Validate repo name
if [[ -z "$REPO" ]]; then
  echo "❌ Error: repo name is empty"
  exit 1
fi

if [[ "$REPO" =~ [^a-zA-Z0-9._-] ]]; then
  echo "❌ Error: repo name contains invalid characters: $REPO"
  echo "   Allowed: alphanumeric, dot, hyphen, underscore"
  exit 1
fi

# ─────────────────────────────────────────────
# Resolve paths
# ─────────────────────────────────────────────
REPO_DIR="${GHQ_ROOT}/${HOST}/${OWNER}/${REPO}"

# ─────────────────────────────────────────────
# Guard: directory already exists
# ─────────────────────────────────────────────
if [[ -d "$REPO_DIR" ]]; then
  echo "❌ Error: directory already exists: $REPO_DIR"
  exit 1
fi

# ─────────────────────────────────────────────
# Create repository
# ─────────────────────────────────────────────
mkdir -p "$REPO_DIR"
cd "$REPO_DIR"

git init -b "$DEFAULT_BRANCH" --quiet

# ─────────────────────────────────────────────
# Generate files
# ─────────────────────────────────────────────
cat > README.md <<EOF
# ${REPO}
EOF

cat > .gitignore <<EOF
.DS_Store
.idea/
.vscode/
EOF

# ─────────────────────────────────────────────
# Initial commit (optional)
# ─────────────────────────────────────────────
if [[ "$INITIAL_COMMIT" == "yes" ]]; then
  git add -A
  git commit -m "Initial commit" --quiet
fi

# ─────────────────────────────────────────────
# Output
# ─────────────────────────────────────────────
echo "✅ Repository created: $REPO_DIR"
echo ""
echo "   Host:    $HOST"
echo "   Owner:   $OWNER"
echo "   Repo:    $REPO"
echo "   Branch:  $DEFAULT_BRANCH"
if [[ "$INITIAL_COMMIT" == "yes" ]]; then
  echo "   Commit:  Initial commit ✔"
fi

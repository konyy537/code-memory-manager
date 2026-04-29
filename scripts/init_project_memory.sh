#!/usr/bin/env bash
set -euo pipefail

# Initialize standard memory files in the current project root.
# Run from the project root.

mkdir -p .

create_if_missing() {
  local file="$1"
  local title="$2"
  if [ ! -f "$file" ]; then
    printf '# %s\n\n' "$title" > "$file"
    echo "created $file"
  else
    echo "exists $file"
  fi
}

if [ ! -d .git ]; then
  git init
fi

create_if_missing "README.md" "Project Name"
create_if_missing "long_memory.md" "Long Memory"
create_if_missing "task_memory.md" "Task Memory"
create_if_missing "CHANGELOG.md" "CHANGELOG"

if [ ! -f .gitignore ]; then
  cat > .gitignore <<'GITIGNORE'
# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/

# Logs
*.log

# Environment
.env
.env.*
!.env.example

# Python
__pycache__/
*.pyc
.venv/
venv/
.pytest_cache/

# Node
node_modules/
dist/
build/

# Data and model artifacts
*.pt
*.pth
*.ckpt
*.onnx
*.pkl
*.joblib
*.zip
*.tar
*.tar.gz

# Temporary files
tmp/
temp/
.cache/
GITIGNORE
  echo "created .gitignore"
else
  echo "exists .gitignore"
fi

git status --short

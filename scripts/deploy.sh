#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

DRY_RUN=false
COMMIT_MESSAGE=""
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY_RUN=true
  if [[ "$#" -gt 1 ]]; then
    echo "Usage: npm run deploy [-- --dry-run | <commit-message>]" >&2
    exit 2
  fi
elif [[ "$#" -gt 0 ]]; then
  COMMIT_MESSAGE="$*"
fi

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: this project is not inside a Git repository." >&2
  exit 1
fi

BRANCH="$(git branch --show-current)"
if [[ -z "$BRANCH" ]]; then
  echo "Error: cannot deploy from a detached HEAD." >&2
  exit 1
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  echo "Error: Git remote 'origin' is not configured." >&2
  exit 1
fi

echo "Running lint..."
npm run lint

echo "Building for production..."
npm run build

if [[ "$DRY_RUN" == true ]]; then
  echo "Dry run complete. No files were staged, committed, or pushed."
  exit 0
fi

git add --all

BLOCKED_FILES=()
while IFS= read -r file; do
  case "$file" in
    .env|*/.env|.env.*|*/.env.*|*.pem|*.key|id_rsa|*/id_rsa|id_ed25519|*/id_ed25519)
      case "$file" in
        .env.example|*/.env.example|.env.sample|*/.env.sample|.env.template|*/.env.template)
          ;;
        *)
          BLOCKED_FILES+=("$file")
          ;;
      esac
      ;;
  esac
done < <(git diff --cached --name-only)

if [[ "${#BLOCKED_FILES[@]}" -gt 0 ]]; then
  echo "Error: refusing to deploy files that may contain secrets:" >&2
  printf '  %s\n' "${BLOCKED_FILES[@]}" >&2
  echo "Remove these files from the staged changes before deploying." >&2
  exit 1
fi

if ! git diff --cached --quiet; then
  echo "Changes to be committed:"
  git diff --cached --stat
  if [[ -z "$COMMIT_MESSAGE" ]]; then
    if [[ ! -t 0 ]]; then
      echo "Error: pass a commit message when running non-interactively." >&2
      echo 'Example: npm run deploy -- "Update website content"' >&2
      exit 1
    fi
    read -r -p "Commit message: " COMMIT_MESSAGE
  fi

  if [[ -z "$COMMIT_MESSAGE" ]]; then
    echo "Error: commit message cannot be empty." >&2
    exit 1
  fi

  git commit -m "$COMMIT_MESSAGE"
else
  echo "No uncommitted changes to commit."
fi

echo "Pushing branch '$BRANCH' to origin..."
git push --set-upstream origin "$BRANCH"
echo "Push complete. If Vercel is connected to this production branch, its deployment should start shortly."

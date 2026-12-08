#!/bin/sh
# Run inside one private, fully staged case directory on the login node.
set -eu
umask 077
tag=${1:-}
case "$tag" in
  ''|*[!a-z0-9-]*|-*) echo "Expected a lowercase run tag" >&2; exit 2 ;;
esac
[ "${#tag}" -le 48 ] || { echo "Run tag too long" >&2; exit 2; }
[ -s case.sbatch ] && [ -f .staged ] || { echo "Case not staged" >&2; exit 2; }
command -v sbatch >/dev/null || { echo "Slurm client unavailable" >&2; exit 2; }
state=.submission
if ! mkdir "$state" 2>/dev/null; then
  if [ -s "$state/receipt" ] && [ "$(cat "$state/tag")" = "$tag" ]; then
    cat "$state/receipt"
    exit 0
  fi
  echo "Submission state unresolved. Reconcile job name, user and submit time before any further submission." >&2
  exit 3
fi
printf '%s\n' "$tag" > "$state/tag"
date -u '+%Y-%m-%dT%H:%M:%SZ' > "$state/started"
if ! sbatch --parsable --job-name="$tag" case.sbatch > "$state/raw" 2> "$state/diagnostic"; then
  echo "No confirmed receipt. Inspect .submission/diagnostic and scheduler history." >&2
  exit 3
fi
if ! LC_ALL=C awk 'NR == 1 && /^[0-9]+(;[a-zA-Z0-9_.-]+)?$/ { ok=1 } END { exit !(ok && NR==1) }' "$state/raw"; then
  echo "Unexpected receipt format. Inspect scheduler history." >&2
  exit 3
fi
mv "$state/raw" "$state/receipt"
cat "$state/receipt"

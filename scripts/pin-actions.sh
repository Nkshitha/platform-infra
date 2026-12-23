#!/bin/bash
# Usage: pin-actions.sh <workflow files...>
set -euo pipefail
for f in "$@"; do
  grep -oE 'uses: [A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+@[A-Za-z0-9_.-]+' "$f" | sort -u | while read -r _ spec; do
    repo=${spec%@*}
    oldref=${spec#*@}
    tag=$oldref
    [[ "$oldref" =~ ^[0-9a-f]{40}$ ]] && continue
    if [ "$oldref" = "master" ] || [ "$oldref" = "main" ]; then
      tag=$(gh api "repos/$repo/releases/latest" --jq .tag_name)
    fi
    read -r type sha < <(gh api "repos/$repo/git/ref/tags/$tag" --jq '.object.type + " " + .object.sha')
    if [ "$type" = "tag" ]; then
      sha=$(gh api "repos/$repo/git/tags/$sha" --jq .object.sha)
    fi
    sed -i -E "s|uses: ${repo}@${oldref}( +#.*)?$|uses: ${repo}@${sha} # ${tag}|" "$f"
    echo "pinned $repo@$oldref -> $sha ($tag)"
  done
done

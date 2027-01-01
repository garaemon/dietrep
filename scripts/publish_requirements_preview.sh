#!/usr/bin/env bash
# Publishes a StrictDoc HTML export to a directory of the gh-pages branch.
#
# Usage: publish_requirements_preview.sh <html-dir> <preview-dir>
#   publish_requirements_preview.sh html pr-12
#   publish_requirements_preview.sh --remove pr-12
#
# Requires GH_TOKEN and GITHUB_REPOSITORY, or PREVIEW_REMOTE for a local test.
# The branch keeps a single commit,
# so that previews of many pushes do not pile up in the repository history.
set -euo pipefail

remove_only=false
if [[ "${1:-}" == "--remove" ]]; then
    remove_only=true
    shift
    preview_dir="${1:?preview directory is required}"
else
    html_dir="$(cd "${1:?HTML directory is required}" && pwd)"
    preview_dir="${2:?preview directory is required}"
fi

if [[ ! "$preview_dir" =~ ^(main|pr-[0-9]+)$ ]]; then
    echo "Invalid preview directory: $preview_dir" >&2
    exit 1
fi

remote="${PREVIEW_REMOTE:-https://x-access-token:${GH_TOKEN}@github.com/${GITHUB_REPOSITORY}.git}"
site_dir="$(mktemp -d)"

if git ls-remote --exit-code --heads "$remote" gh-pages > /dev/null; then
    git clone --quiet --depth 1 --branch gh-pages "$remote" "$site_dir"
else
    git init --quiet --initial-branch gh-pages "$site_dir"
    git -C "$site_dir" remote add origin "$remote"
fi

rm -rf "${site_dir:?}/${preview_dir}"
if [[ "$remove_only" == false ]]; then
    cp -R "$html_dir" "$site_dir/$preview_dir"
fi
# GitHub Pages runs Jekyll by default, and Jekyll drops the _static directory
# that StrictDoc writes.
touch "$site_dir/.nojekyll"

cd "$site_dir"
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git checkout --quiet --orphan gh-pages-next
git add --all
git commit --quiet --message "Publish requirements previews"
git push --quiet --force origin gh-pages-next:gh-pages
echo "Updated $preview_dir on gh-pages"

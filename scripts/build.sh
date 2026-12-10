#!/usr/bin/env bash
# Builds the site from one convex-objects ref into public/: clones it fresh into src/, runs
# prepare-content.sh, then Hugo.
#   CO_REF   the ref to build from (required):
#              refs/tags/v<version>  production: exactly that tag; a branch of the same name never
#                                    wins, and a missing tag fails the build
#              <branch or tag>       previews and local builds: fetched by name
#              <40-character SHA>    a full commit SHA also works (GitHub serves reachable commits)
#            The rest of the build (footer, GitHub links) sees the short name (v<version>).
#   CO_REPO  where to clone from (default: GitHub; a local path works for local builds)
#   HUGO     hugo binary (default: .bin/hugo, else hugo on PATH)
#   PREVIEW_BASE_URL  only for preview builds: the address the preview is served at. It becomes
#            Hugo's baseURL (canonical and link-preview URLs, llms.txt, the markdown copies), and
#            public/_headers gets an `X-Robots-Tag: noindex` rule for every path.
# Always writes public/version.txt: the version in package.json at the ref, bare (0.1.0).
set -euo pipefail
cd "$(dirname "$0")/.."
: "${CO_REF:?set CO_REF to refs/tags/v<version>, or a convex-objects branch or tag}"
CO_REPO="${CO_REPO:-https://github.com/sayedhfatimi/convex-objects.git}"
HUGO="${HUGO:-$( [ -x .bin/hugo ] && echo .bin/hugo || echo hugo )}"
PREVIEW_BASE_URL="${PREVIEW_BASE_URL:-}"

# A ref name only: no options (-x), refspecs (a:b, +a) or revision syntax (a^, a~1).
if ! [[ "$CO_REF" =~ ^[A-Za-z0-9][A-Za-z0-9._/-]*$ ]] || ! git check-ref-format --allow-onelevel "$CO_REF"; then
  echo "error: CO_REF '$CO_REF' is not a branch or tag name" >&2
  exit 1
fi
if [ -n "$PREVIEW_BASE_URL" ] && ! [[ "$PREVIEW_BASE_URL" =~ ^https://[A-Za-z0-9.-]+/$ ]]; then
  echo "error: PREVIEW_BASE_URL must look like https://host/ (with the trailing slash)" >&2
  exit 1
fi

rm -rf public src
# A shallow fetch of the one ref; `git clone --branch <annotated tag>` warns. A full ref
# (refs/tags/…) matches only itself on the remote.
git init --quiet src
git -C src fetch --quiet --depth 1 "$CO_REPO" "$CO_REF"
git -C src -c advice.detachedHead=false checkout --quiet FETCH_HEAD
CO_REF="${CO_REF#refs/tags/}"
CO_REF="${CO_REF#refs/heads/}"
export CO_REF
scripts/prepare-content.sh

hugo_args=(build --quiet --cleanDestinationDir --destination public)
[ -n "$PREVIEW_BASE_URL" ] && hugo_args+=(--baseURL "$PREVIEW_BASE_URL")
"$HUGO" "${hugo_args[@]}"

jq -r .version data/build.json > public/version.txt
if [ -n "$PREVIEW_BASE_URL" ]; then
  # a preview must never be indexed; the header covers every file type, unlike a <meta> tag
  printf '\n# preview build: never indexed\n/*\n  X-Robots-Tag: noindex\n' >> public/_headers
fi
echo "built public/ from convex-objects $CO_REF${PREVIEW_BASE_URL:+ (preview at $PREVIEW_BASE_URL)}"

#!/usr/bin/env bash
set -euo pipefail

refName="${1:-}"
if [ -z "$refName" ]; then
  echo "No tag or ref name was supplied" >&2
  exit 1
fi

if [[ "$refName" == refs/heads/* ]]; then
  echo "Expected a package tag (e.g. @itwin/service-authorization_v2.2.0), got branch ref: $refName" >&2
  exit 1
fi

echo "Ref name passed in: $refName"

tagName="${refName#refs/tags/}"
if [[ "$tagName" != *_v* ]]; then
  echo "Expected a package tag matching <package>_v<version>, got: $tagName" >&2
  exit 1
fi
echo "Tag name was parsed as: $tagName"

packageName="${tagName%_v*}"
echo "Package name was parsed as: $packageName"
packageVersion="${tagName##*_v}"
echo "Package version was parsed as: $packageVersion"

if gh release view "$tagName" >/dev/null 2>&1; then
  echo "GitHub release for $tagName already exists; skipping."
  exit 0
fi

packageDirectory=""
for dir in ./packages/*; do
  if [ -f "$dir/package.json" ]; then
    packageNameInJson=$(jq -r '.name' "$dir/package.json")
    if [ "$packageNameInJson" = "$packageName" ]; then
      packageDirectory="$dir"
      break
    fi
  fi
done

if [ -z "$packageDirectory" ]; then
  echo "No package directory found for package name: $packageName" >&2
  exit 1
fi
echo "Package directory was determined as: $packageDirectory"

(
  cd "$packageDirectory"

  changelogMd="CHANGELOG.md"
  if [ ! -f "$changelogMd" ]; then
    echo "Changelog file not found: $changelogMd" >&2
    exit 1
  fi

  pnpm build

  releaseNoteText=$(awk -v version="$packageVersion" '$0 == "## " version {flag=1; print; next} /^## /{flag=0} flag' "$changelogMd")
  if [ -z "$releaseNoteText" ]; then
    echo "No changelog entry found for version $packageVersion in $packageDirectory/$changelogMd" >&2
    exit 1
  fi
  echo "Release note text was extracted as: $releaseNoteText"

  artifactDirs=()
  for d in lib dist; do
    if [ -d "$d" ]; then
      artifactDirs+=("$d")
    fi
  done
  if [ "${#artifactDirs[@]}" -eq 0 ]; then
    echo "No build output directories (lib or dist) found in $packageDirectory" >&2
    exit 1
  fi

  zipFileName="${tagName#@itwin/}"
  zipFileName="${zipFileName#@bentley/}"
  echo "Zip file name was parsed as: $zipFileName"
  trap 'rm -f "$zipFileName.zip" "$zipFileName.tar.gz"' EXIT

  zip -r "$zipFileName.zip" "${artifactDirs[@]}"
  tar -czvf "$zipFileName.tar.gz" "${artifactDirs[@]}"

  gh release create "$tagName" \
    "$zipFileName.zip" \
    "$zipFileName.tar.gz" \
    --notes "$releaseNoteText" \
    --verify-tag
)

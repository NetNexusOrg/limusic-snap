#!/usr/bin/env bash
#
# Point the recipe at an upstream prerelease tag.
#
#   scripts/prepare-prerelease.sh v1.5.0-rc.1        # revision 1
#   scripts/prepare-prerelease.sh v1.5.0-rc.1 2      # revision 2
#
# The optional second argument is the packaging revision. It only changes when
# the same upstream prerelease is rebuilt (a packaging fix, or a build that was
# made before a recipe change), so 1.5.0-rc.1-1 and 1.5.0-rc.1-2 are both valid.
#
# Used by CI for the candidate channel. Only the recipe changes: prereleases are
# not documented in the README and do not get an AppStream release entry.
set -euo pipefail

usage() {
  echo "usage: $0 vX.Y.Z-<prerelease> [revision]" >&2
  exit 2
}

[ $# -ge 1 ] && [ $# -le 2 ] || usage
tag=$1
revision=${2:-1}
if [[ ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+-.+$ ]]; then
  echo "error: '$tag' is not a vX.Y.Z-<prerelease> tag" >&2
  exit 2
fi
if [[ ! "$revision" =~ ^[1-9][0-9]*$ ]]; then
  echo "error: '$revision' is not a positive revision number" >&2
  exit 2
fi

root=$(cd -- "$(dirname -- "$0")/.." && pwd)
cd "$root"

base=${tag#v}
version="${base}-${revision}"

sed -i \
  -e "s/^version: \".*\"$/version: \"$version\"/" \
  -e "s/^\([[:space:]]*\)source-tag: .*$/\1source-tag: $tag/" \
  -e "s/builds upstream v[0-9][0-9.]* /builds upstream $tag /" \
  snap/snapcraft.yaml

grep -q "^version: \"$version\"$" snap/snapcraft.yaml \
  || { echo "error: version was not set" >&2; exit 1; }
grep -q "source-tag: $tag" snap/snapcraft.yaml \
  || { echo "error: source-tag was not set" >&2; exit 1; }

echo "Preparing the candidate $tag as $version"
git diff --stat

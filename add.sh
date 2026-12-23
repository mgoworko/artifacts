#!/usr/bin/env bash
# Adds the artifacts of a release to this repository and commits them. Release workflows of the libraries run it.
# Usage: add.sh <directory with the published artifacts> <library> <version>
set -euo pipefail

from=$(realpath "$1")
library=$2
version=$3
group=io/github/mgoworko

fail() { echo "error: $*" >&2; exit 1; }

cd "$(dirname "$0")"
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+([.-][0-9A-Za-z.-]+)?$ && $version != *SNAPSHOT* ]] || fail "not a release version: $version"

# Everything has to belong to this version of our own artifacts
unexpected=$(cd "$from" && find . ! -type d ! -path "./$group/*/$version/*")
[[ -z $unexpected ]] || fail "unexpected files:"$'\n'"$unexpected"
[[ -z $(find "$from" -type l) ]] || fail "symbolic links"
[[ -n $(find "$from" -name '*.pom') ]] || fail "no artifacts in $from"

# Resolvers of whoever built it, maybe private
if grep -rl --include='*.pom' '<repositor' "$from"; then fail "repositories in the POMs above"; fi

for directory in "$from/$group"/*/"$version"; do
  target=$group/$(basename "$(dirname "$directory")")/$version
  [[ ! -e $target ]] || fail "$target is already published"
done

mkdir -p "$group"
cp -R "$from/$group/." "$group/"
git add "$group"
git commit --quiet -m "Publish $library $version"
git show --stat --format='%h %s' HEAD | tail -1

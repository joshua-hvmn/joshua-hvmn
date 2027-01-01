#!/usr/bin/env bash
#
# Draws the README's images from the git history of my repositories: graph-{dark,light}.svg and
# stats-{dark,light}.svg, into the directory given (default: out). profile.conf says what goes in them.
#
#   ./draw.sh [directory]
#
# Needs bash, git and awk. No API and no token: it clones the repositories and counts.
# .github/workflows/draw.yml runs it every week, and puts the result on the `output` branch.

set -euo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
out=${1:-$here/out}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

fail() {
    echo "draw.sh: $*" >&2
    exit 1
}

owner='' projects=() others=() events=()
while read -r kind value label || [[ -n $kind ]]; do
    case $kind in
    '' | '#'*) ;;
    owner) owner=$value ;;
    project) projects+=("$value") ;;
    other) others+=("$value") ;;
    event)
        [[ $value =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || fail "profile.conf: not a YYYY-MM-DD date: $value"
        events+=("$value|$label")
        ;;
    *) fail "profile.conf: expected owner, project, other or event, not: $kind" ;;
    esac
done <"$here/profile.conf"
[[ -n $owner ]] || fail "profile.conf: no owner"
((${#projects[@]} >= 1 && ${#projects[@]} <= 12)) || fail "profile.conf: needs 1 to 12 projects"

# What the awk programs read, one record per line (n is the repository's number):
#   event|date|label    repo|n|project or other|name    commit|n|date
#   release|n|date|tag  code|n|language|bytes
collect() {
    local n=0 name kind=project
    if ((${#events[@]})); then
        printf 'event|%s\n' "${events[@]}" | sort # oldest first
    fi
    for name in "${projects[@]}" -- "${others[@]}"; do
        if [[ $name == -- ]]; then
            kind=other
            continue
        fi
        git clone --quiet --bare "https://github.com/$owner/$name" "$work/$name.git"
        printf 'repo|%s|%s|%s\n' "$n" "$kind" "$name"
        count_history "$n" "$work/$name.git"
        count_code "$n" "$work/$name.git"
        n=$((n + 1))
    done
}

# Everyone's commits on every branch, except merges and bots, and the stable releases, lowest
# version first.
count_history() { # count_history n repository
    git -C "$2" log --all --no-merges --format='%as|%ae' |
        awk -F'|' -v n="$1" '$2 !~ /\[bot\]/ { print "commit|" n "|" $1 }'
    git -C "$2" for-each-ref --sort=v:refname \
        --format='%(creatordate:short)|%(refname:short)' refs/tags |
        awk -F'|' -v n="$1" '$2 ~ /^v?[0-9]+\.[0-9]+\.[0-9]+$/ { print "release|" n "|" $0 }'
}

# Bytes of each language on the default branch. languages.conf says what counts.
count_code() { # count_code n repository
    git -C "$2" ls-tree -r -l HEAD |
        awk -v n="$1" -v repository="$2" -f "$here/awk/languages.awk" "$here/languages.conf" -
}

draw() { # draw graph|stats dark|light < records
    awk -F'|' -v theme="$2" -v today="$(date -u +%F)" \
        -f "$here/awk/common.awk" -f "$here/awk/$1.awk"
}

collect >"$work/records"
for image in graph stats; do
    for theme in dark light; do
        draw "$image" "$theme" <"$work/records" >"$work/$image-$theme.svg"
    done
done
mkdir -p "$out"
mv "$work"/*.svg "$out/"

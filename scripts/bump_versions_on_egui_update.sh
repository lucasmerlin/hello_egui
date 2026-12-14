#!/usr/bin/env bash
# Fix up the release PR after an egui update.
#
# An egui update is a breaking change for every crate, but the update commit
# doesn't touch the individual crates, so release-plz proposes patch bumps for
# them. This script runs on the release PR branch: every published crate whose
# pending bump is only patch-level gets the next minor version instead, and
# "Update egui to x.y" is added to its changelog section.
#
# Each crate is checked on its own: it gets the minor bump if its last release
# on crates.io used an older egui. So crates that were already released for the
# new egui (e.g. in the egui update PR) don't make the others look up to date.
# Crates without a direct egui dependency (hello_egui) get the minor bump if any
# other crate does.
#
# Idempotent: crates whose pending version already increases the minor (or
# more) are left alone.
#
# Used by .github/workflows/release-plz.yml on every push to main; can also be
# run locally on a checked-out release PR branch.
# Requires: jq, curl, release-plz (https://release-plz.dev).
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

if ! git diff --quiet; then
    echo "error: working tree has uncommitted changes" >&2
    exit 1
fi

# Sparse index URL for a crate (name must be at least 4 characters long).
index_url() {
    local name=$1
    echo "https://index.crates.io/${name:0:2}/${name:2:2}/${name}"
}

# Latest non-yanked release of a crate as "version<TAB>egui requirement", from
# the crates.io index. Empty if it was never published. The egui requirement is
# "-" if that release doesn't depend on egui.
published_release() {
    curl -fsSL "$(index_url "$1")" 2>/dev/null |
        jq -rs '[.[] | select(.yanked | not)] | last // empty
            | [.vers, ([.deps[] | select(.name == "egui")][0].req // "-")] | @tsv' || true
}

# "major.minor" of a version or version requirement like "^0.36.0".
major_minor() {
    sed -E 's/^[^0-9]*([0-9]+\.[0-9]+).*/\1/' <<<"$1"
}

metadata=$(cargo metadata --no-deps --format-version 1)

# The workspace's egui version, used for the changelog entry.
local_egui=$(major_minor "$(jq -r '.packages[]
    | select(.name == "egui_dnd")
    | [.dependencies[] | select(.name == "egui")][0].req' <<<"$metadata")")

bumps=()    # crate@version arguments for release-plz set-version
changelogs=()   # "path<TAB>version" of the changelog sections to edit
no_egui=()  # "name<TAB>next<TAB>manifest" of crates without a direct egui dependency
egui_updated=false

bump() {
    local name=$1 version=$2 next=$3 manifest=$4
    echo "$name: $version -> $next"
    bumps+=("$name@$next")
    changelogs+=("$(dirname "$manifest")/CHANGELOG.md	$next")
}

while IFS=$'\t' read -r name version egui manifest; do
    IFS=$'\t' read -r published published_egui <<<"$(published_release "$name")"
    if [[ -z "$published" ]]; then
        echo "$name: not published yet, skipping"
        continue
    fi
    if [[ "$egui" != "-" && "$(major_minor "$egui")" != "$(major_minor "$published_egui")" ]]; then
        egui_updated=true
    fi
    next="$(cut -d. -f1 <<<"$published").$(($(cut -d. -f2 <<<"$published") + 1)).0"
    if [[ "$version" == "$published" ]]; then
        echo "$name: no pending release, skipping"
    elif [[ "$(major_minor "$version")" != "$(major_minor "$published")" ]]; then
        echo "$name: already bumped to $version (published: $published)"
    elif [[ "$egui" == "-" ]]; then
        no_egui+=("$name	$version	$next	$manifest")
    elif [[ "$(major_minor "$egui")" == "$(major_minor "$published_egui")" ]]; then
        echo "$name: $published was already released for egui $local_egui, keeping $version"
    else
        bump "$name" "$version" "$next" "$manifest"
    fi
done < <(jq -r '.packages[] | select(.publish == null)
    | [.name, .version,
       ([.dependencies[] | select(.name == "egui" and .kind == null)][0].req // "-"),
       .manifest_path] | @tsv' <<<"$metadata")

if [[ "$egui_updated" != true ]]; then
    echo "egui $local_egui matches the published crates, nothing to do"
    exit 0
fi
echo "egui was updated to $local_egui"

for entry in ${no_egui[@]+"${no_egui[@]}"}; do
    IFS=$'\t' read -r name version next manifest <<<"$entry"
    bump "$name" "$version" "$next" "$manifest"
done

if [[ ${#bumps[@]} -eq 0 ]]; then
    echo "all pending releases already bump the minor version, nothing to do"
    exit 0
fi

# Updates the versions, the version requirements of dependent crates, and
# renames the pending changelog sections.
release-plz set-version "${bumps[@]}"

# Name the egui update in the changelog sections: without a commit that touches
# the crate, release-plz only writes a generic "update Cargo.toml dependencies"
# entry for it. Sections that already mention the egui update are left alone.
# That happens when a real commit touched the crate, like "Update to egui 0.38".
for entry in "${changelogs[@]}"; do
    path=${entry%	*}
    version=${entry#*	}
    if awk -v header="## $version" '
        $0 == header { insection = 1; next }
        insection && /^## / { exit }
        insection && /^- Update (to )?egui/ { found = 1; exit }
        END { exit !found }
    ' "$path"; then
        continue
    fi
    awk -v header="## $version" -v entry="- Update egui to $local_egui" '
        $0 == header { print; print ""; print entry; insection = 1; skipblank = 1; next }
        insection && /^## / { insection = 0 }
        insection && $0 == "- update Cargo.toml dependencies" { next }
        skipblank { skipblank = 0; if ($0 == "") next }
        { print }
    ' "$path" > "$path.tmp"
    mv "$path.tmp" "$path"
done

cargo update --workspace --quiet

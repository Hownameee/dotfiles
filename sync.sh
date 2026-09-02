#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
config="$repo_dir/sync_items.conf"

usage() {
    echo "Usage: ./sync.sh {in|out} [--dry-run]"
    echo "  in   Copy configs from this machine into the repo"
    echo "  out  Copy configs from the repo onto this machine"
}

direction="${1:-}"
[[ "$direction" == "in" || "$direction" == "out" ]] || { usage; exit 1; }
shift

dry_run=false
[[ "${1:-}" == "--dry-run" ]] && dry_run=true
[[ $# -le 1 ]] || { usage; exit 1; }

if [[ "$direction" == "out" && "$dry_run" == false ]]; then
    read -r -p "Copy repo configs onto this machine? [y/N] " answer
    [[ "$answer" =~ ^[Yy]([Ee][Ss])?$ ]] || exit 0
fi

while IFS=: read -r repo_path machine_path; do
    [[ -z "$repo_path" || "$repo_path" == \#* ]] && continue

    if [[ "$repo_path" == *.credentials ]]; then
        echo "skip: credentials are never synced"
        continue
    fi

    machine_path="${machine_path/#\~/$HOME}"

    if [[ "$direction" == "in" ]]; then
        source_path="$machine_path"
        target_path="$repo_dir/$repo_path"
    else
        source_path="$repo_dir/$repo_path"
        target_path="$machine_path"
    fi

    if [[ ! -e "$source_path" ]]; then
        echo "skip: $source_path does not exist"
        continue
    fi

    echo "$source_path -> $target_path"
    [[ "$dry_run" == true ]] && continue

    if [[ -d "$source_path" ]]; then
        mkdir -p "$target_path"
        cp -a "$source_path"/. "$target_path"/
    else
        mkdir -p "$(dirname "$target_path")"
        cp -a "$source_path" "$target_path"
    fi
done < "$config"

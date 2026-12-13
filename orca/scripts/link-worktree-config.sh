#!/usr/bin/env bash
# Optional local Orca setup hook. Pass each ignored file to share as an argument.
set -euo pipefail

(( $# )) || exit 0

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

root=$(cd -- "${ORCA_ROOT_PATH:?Orca must supply the primary checkout}" && pwd -P)
tree=$(cd -- "${ORCA_WORKTREE_PATH:?Orca must supply the new worktree}" && pwd -P)
[[ "$root" != "$tree" ]] || fail "Expected a separate worktree"
for dir in "$root" "$tree"; do
  top=$(git -C "$dir" rev-parse --show-toplevel)
  [[ "$dir" == "$top" ]] || fail "Expected a checkout root: $dir"
done
root_git=$(git -C "$root" rev-parse --path-format=absolute --git-common-dir)
tree_git=$(git -C "$tree" rev-parse --path-format=absolute --git-common-dir)
[[ "$root_git" -ef "$tree_git" ]] || fail "Checkouts belong to different repositories"

# Validate the full list before creating anything, including parent directories.
for file in "$@"; do
  case "/$file/" in
    *//*|*/./*|*/../*|*/.[gG][iI][tT]/*|/:*) fail "Expected a relative file path: $file" ;;
  esac
  parent=$file
  while [[ "$parent" == */* ]]; do
    parent=${parent%/*}
    for dir in "$root" "$tree"; do
      path="$dir/$parent"
      [[ ! -L "$path" && ( ! -e "$path" || -d "$path" ) ]] ||
        fail "Expected a real parent directory: $path"
    done
  done

  source="$root/$file"
  dest="$tree/$file"
  # A generated config can itself be a link. Follow it through the main checkout.
  [[ -f "$source" ]] || fail "Expected a regular file: $source"
  if [[ -e "$dest" || -L "$dest" ]]; then
    [[ -L "$dest" && "$dest" -ef "$source" ]] || fail "Existing file differs: $dest"
  fi
  for dir in "$root" "$tree"; do
    git -C "$dir" check-ignore -q -- "$file" || fail "File must be ignored in $dir: $file"
  done
done

for file in "$@"; do
  if [[ ! -L "$tree/$file" ]]; then
    mkdir -p "$(dirname "$tree/$file")"
    ln -s "$root/$file" "$tree/$file"
  fi
done

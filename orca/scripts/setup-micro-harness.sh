#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.rbenv/shims:$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"
scripts=$(cd -- "$(dirname -- "$0")" && pwd -P)
cd -- "${ORCA_WORKTREE_PATH:?Orca must supply the new worktree}"
root=${ORCA_ROOT_PATH:?Orca must supply the main checkout}

if command -v rbenv >/dev/null; then
  ruby_root=$(rbenv prefix)
  export PATH="$ruby_root/bin:$PATH"
fi
ruby -ryaml -rminitest -e 'abort "Ruby needs YAML.safe_load_file" unless YAML.respond_to?(:safe_load_file); puts RUBY_DESCRIPTION'
ruby -c bin/plugins-update

files=()
for file in "$@"; do
  if [[ -f "$root/$file" ]]; then files+=("$file"); fi
done
if (( ${#files[@]} )); then
  bash "$scripts/link-worktree-config.sh" "${files[@]}"
fi
printf 'Setup complete for %s\n' "$ORCA_WORKTREE_PATH"

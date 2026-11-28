# Shared helpers. Sourced by the hooks; never run on its own.
# Hooks read Claude Code's JSON on stdin. No jq/python/node on a fresh Mac,
# so fields are pulled with sed.
# shortcut: sed JSON parsing breaks on paths with escaped quotes; switch to a
# real parser if a client ever has one.

json_field() { # $1 = field name; reads $INPUT
  printf '%s' "$INPUT" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -n 1
}

# Walk up from $1 to find the brain root (the folder holding knowledge-map.md).
brain_root() {
  d="$1"
  while [ -n "$d" ] && [ "$d" != "/" ]; do
    [ -f "$d/knowledge-map.md" ] && { printf '%s' "$d"; return 0; }
    d=$(dirname "$d")
  done
  return 1
}

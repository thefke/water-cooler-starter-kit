#!/usr/bin/env bash
# Part of the water cooler starter kit, version 2. Runs on Linux, macOS and in Claude Code in the browser.
#
# mirror.sh <path-to-arm>          copy the shared files from the head into the arm
# mirror.sh check <path-to-arm>    list every copy that is stale, missing or left over
# mirror.sh collect <path-to-arm>  copy the arm's STATUS.md into the head as arms/<arm>.md
#
# Exit code: 0 all fine, 1 something needs your attention, 2 wrong call.
set -euo pipefail
unset CDPATH

HEAD_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
LIST="$HEAD_DIR/tools/mirror/mirror-list.txt"    # what every arm gets
NEVER="$HEAD_DIR/tools/mirror/never-mirror.txt"  # optional: words that must never leave the head, one per line
NOTE_ARM="Copy from the head, never edit here"
NOTE_HEAD="Copy from the arm, never edit here"

usage() { echo "usage: mirror.sh [check|collect] <path-to-arm>" >&2; exit 2; }

MODE=copy
case "${1:-}" in check|collect) MODE="$1"; shift ;; esac
[ $# -eq 1 ] || usage
[ -e "$1/.git" ] || { echo "not a repo: $1 (for a test folder run \"git init\" in it first)" >&2; exit 2; }
ARM="$(cd "$1" && pwd)"
[ ! "$ARM" -ef "$HEAD_DIR" ] || { echo "that is the head itself: $1" >&2; exit 2; }
STATUS_COPY="arms/$(basename "$ARM").md"
MANIFEST="$ARM/head-knowledge/.mirrored"  # what the last run copied, so the arm's own files stay untouched
NEW="$(mktemp)"; OLD="$(mktemp)"
trap 'rm -f "$NEW" "$OLD"' EXIT
[ ! -f "$MANIFEST" ] || LC_ALL=C tr -d '\r' < "$MANIFEST" > "$OLD"
UTF8="$(locale -a 2>/dev/null | grep -iE '^(C|en_US)\.utf-?8$' | head -n 1 || true)"  # so that Müller finds MÜLLER
BAD=0; MISSING=0; SEEN="|"

# Prints a file with the note on top. A file that starts with frontmatter (---) gets the note
# inside it as a comment, otherwise a skill would lose its name and description.
render() { # $1 file, $2 note
  case "$1" in
    *.md)
      if [ "$(head -n 1 "$1" | tr -d '\r')" = "---" ]; then
        printf -- '---\n# %s\n' "$2"; tail -n +2 "$1"
      else
        printf '%s\n\n' "$2"; cat "$1"
      fi ;;
    *) cat "$1" ;;
  esac
}

# $1 source, $2 note, $3 copy. Windows line endings don't count as a difference.
same() { [ -f "$3" ] && cmp -s <(render "$1" "$2" | LC_ALL=C tr -d '\r') <(LC_ALL=C tr -d '\r' < "$3"); }
# a copy: on the list of the last run, or it carries the note in its first two lines (version 1)
known() { grep -qxF -- "$1" "$OLD" || { [ -f "$ARM/$1" ] && [[ "$(head -n 2 "$ARM/$1" | LC_ALL=C tr -d '\000')" == *"$NOTE_ARM"* ]]; }; }
# An arm may keep its own settings if they are at least as strict: every rule in the head's
# deny list is in the arm's deny list, every ask rule is in its ask or deny list.
section() { # $1 file, $2 deny or ask: the rules in that list of "permissions", one per line
  LC_ALL=C tr -d '\r\n' < "$1" | grep -oE '"([^"\\]|\\.)*"|[][{}]' | awk -v key="\"$2\"" '
    $0=="{" {d++} $0=="}" {d--}
    on==2 && $0=="]" {on=0}  on==2 {print}
    on==1 {on=($0=="[")?2:0}  d==1 && /^"/ {top=$0}
    d==2 && top=="\"permissions\"" && on==0 && $0==key {on=1}'
}
valid() { ! python3 -c '' 2>/dev/null || python3 -m json.tool < "$1" >/dev/null 2>&1; }  # broken JSON locks nothing
covered() { # $1 source, $2 the arm's own file
  local rule deny both
  { [ -f "$2" ] && valid "$2"; } || return 1
  deny="$(section "$2" deny)"; both="$deny"$'\n'"$(section "$2" ask)"
  while IFS= read -r rule; do grep -qxF -- "$rule" <<< "$deny" || return 1; done < <(section "$1" deny)
  while IFS= read -r rule; do grep -qxF -- "$rule" <<< "$both" || return 1; done < <(section "$1" ask)
}
# copies of a version 1 script are on no list, but they carry the note
while IFS= read -r file; do
  if ! grep -qxF -- "$file" "$OLD" && known "$file"; then echo "$file" >> "$OLD"; fi
done < <(cd "$ARM" && grep -rlF -- "$NOTE_ARM" head-knowledge .claude/skills 2>/dev/null)

forbidden() { # prints the first word from never-mirror.txt that appears in file $1
  local word
  [ -f "$NEVER" ] || return 1
  while IFS= read -r word || [ -n "$word" ]; do
    word="${word#$'\xef\xbb\xbf'}"; word="${word%$'\r'}"
    word="${word#"${word%%[![:space:]]*}"}"; word="${word%"${word##*[![:space:]]}"}"
    case "$word" in ''|'#'*) continue ;; esac
    if LC_ALL="${UTF8:-C}" grep -qiF -- "$word" "$1" || LC_ALL="${UTF8:-C}" grep -qiF -- "$word" <<< "${1#"$HEAD_DIR"/}"; then
      printf '%s' "$word"; return 0
    fi
  done < "$NEVER"
  return 1
}

one() { # $1 source, $2 target relative to the arm
  local src="$1" rel="$2" dst="$ARM/$2" word
  case "$SEEN" in *"|$rel=$src|"*) return 0 ;; esac  # the same line twice
  SEEN="$SEEN$rel=$src|"
  if grep -qxF -- "$rel" "$NEW"; then
    echo "conflict: two files on the list want to be $rel"; BAD=1; return
  fi
  if word="$(forbidden "$src")"; then
    echo "blocked: ${src#"$HEAD_DIR"/} contains \"$word\" from never-mirror.txt"; BAD=1
    if known "$rel"; then echo "$rel" >> "$NEW"; echo "  the arm still has an older copy: $rel"; fi
    return 0
  fi
  if [ -e "$dst" ] && ! same "$src" "$NOTE_ARM" "$dst" && { ! known "$rel" || { [ "$rel" = .claude/settings.json ] && ! covered "$dst" "$src"; }; }; then
    if known "$rel"; then echo "$rel" >> "$NEW"; fi
    if [ "$rel" = .claude/settings.json ] && covered "$src" "$dst"; then
      echo "the arm's own settings hold all shared rules: $rel"; return 0
    fi
    echo "conflict: $rel is the arm's own file, not touched"; BAD=1
    if [ "$rel" = .claude/settings.json ]; then echo "  add the head's deny and ask lines to it, or delete it and run this again"
    else echo "  only an old copy? Delete it and run this again. Really the arm's own? Rename it"; fi
    return 0
  fi
  echo "$rel" >> "$NEW"
  if [ "$MODE" = check ]; then
    same "$src" "$NOTE_ARM" "$dst" || { echo "stale or missing: $rel"; BAD=1; }
  else
    mkdir -p "$(dirname "$dst")"
    same "$src" "$NOTE_ARM" "$dst" || render "$src" "$NOTE_ARM" > "$dst"
    if [ -x "$src" ]; then chmod +x "$dst"; fi
    echo "copied: $rel"
  fi
}

target() { # skills and settings keep their place, everything else goes to head-knowledge/
  case "$1" in
    .claude/*) printf '%s' "$1" ;;
    skills/*)  printf '.claude/%s' "$1" ;;
    *)         printf 'head-knowledge/%s' "$(basename "$1")" ;;
  esac
}

# --- collect: the way back, from the arm to the head ---
if [ "$MODE" = collect ]; then
  [ -f "$ARM/STATUS.md" ] || { echo "no STATUS.md in $ARM"; exit 1; }
  mkdir -p "$HEAD_DIR/arms"
  render "$ARM/STATUS.md" "$NOTE_HEAD" > "$HEAD_DIR/$STATUS_COPY"
  echo "collected: $STATUS_COPY"
  exit 0
fi

# --- copy or check: from the head to the arm ---
[ -f "$LIST" ] || { echo "missing: tools/mirror/mirror-list.txt" >&2; exit 2; }
while IFS= read -r line || [ -n "$line" ]; do
  line="${line%$'\r'}"; line="${line#./}"
  case "$line" in ''|'#'*) continue ;; esac
  src="$HEAD_DIR/$line"
  # heads built with the first version of the prompt keep their skills in skills/
  if [ ! -e "$src" ]; then
    case "$line" in .claude/skills/*) [ ! -e "$HEAD_DIR/${line#.claude/}" ] || src="$HEAD_DIR/${line#.claude/}" ;; esac
  fi
  if [ -d "$src" ]; then
    while IFS= read -r file; do
      one "$file" "$(target "${line%/}")${file#"${src%/}"}"
    done < <(find -L "${src%/}/" -type f ! -name .DS_Store | sed 's|//|/|' | LC_ALL=C sort)
  elif [ -f "$src" ]; then
    one "$src" "$(target "$line")"
  else
    echo "missing in the head: $line"; BAD=1; MISSING=1
  fi
done < "$LIST"

[ -s "$NEW" ] || [ "$BAD" -ne 0 ] || { echo "mirror-list.txt names no file, nothing touched" >&2; exit 2; }

# leftovers: copied by an earlier run, no longer on the list or gone from the head
if [ -s "$OLD" ]; then
  while IFS= read -r rel; do
    grep -qxF -- "$rel" "$NEW" && continue
    [ -e "$ARM/$rel" ] || continue
    if [ "$MISSING" -ne 0 ]; then  # a typo in the list must not delete the arm's lock
      echo "kept until the list is repaired: $rel"; echo "$rel" >> "$NEW"; continue
    fi
    if [ "$MODE" = check ]; then
      echo "left over, no longer shared: $rel"; BAD=1
    elif [ "$rel" = .claude/settings.json ]; then  # never take the lock away silently
      echo "kept: $rel holds the arm's lock for sending mail. Delete it by hand if you mean it"; echo "$rel" >> "$NEW"; BAD=1
    else
      rm -f "$ARM/$rel"
      rmdir "$(dirname "$ARM/$rel")" 2>/dev/null || true
      echo "removed: $rel"
    fi
  done < "$OLD"
fi

if [ "$MODE" = copy ]; then
  mkdir -p "$ARM/head-knowledge"
  cp "$NEW" "$MANIFEST"
else
  for f in about-me permissions writing-style; do
    awk '/^```/{c=!c} !c' "$ARM/CLAUDE.md" 2>/dev/null | grep "^@head-knowledge/$f.md" >/dev/null || { echo "the arm's CLAUDE.md does not load a shared file: add the line @head-knowledge/$f.md, not in a code block"; BAD=1; }
  done
  SET=.claude/settings.json
  { [ -n "$(section "$HEAD_DIR/$SET" deny)" ] && covered "$HEAD_DIR/$SET" "$ARM/$SET"; } || { echo "no working lock: $SET in the head or the arm is missing, broken or lacks a shared rule"; BAD=1; }
  if ign="$({ cat "$NEW"; echo "$SET"; } | sort -u | git -C "$ARM" check-ignore --stdin)"; then echo "ignored by the arm's .gitignore, never reaches main:" $ign; BAD=1; fi
  [ -f "$ARM/STATUS.md" ] || { echo "no STATUS.md in the arm: copy it from templates/arm-template.md in github.com/thefke/water-cooler-starter-kit"; BAD=1; }
  if [ -f "$ARM/STATUS.md" ] && ! same "$ARM/STATUS.md" "$NOTE_HEAD" "$HEAD_DIR/$STATUS_COPY"; then
    echo "status not collected yet: run mirror.sh collect for this arm"; BAD=1
  fi
  [ "$BAD" -ne 0 ] || echo "all copies match the head"
fi
exit "$BAD"

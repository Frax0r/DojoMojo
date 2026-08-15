#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# validate-no-commit.sh — PreToolUse(Bash) guard for the Dojo project.
#
# Blocks every Git invocation that could mutate repository state or history.
#
# POLICY (Codex ruling C5, .ai-collaboration/reviews/codex-claude-context-
# bootstrap-ruling.md; .ai-collaboration/STATE.md "Git publication owner: User"):
#
#   No agent stages, commits, pushes, merges, rebases, resets, restores,
#   cleans, stashes, or changes refs/branches/tags. There is NO bypass.
#   Passing validation does NOT grant Git authority. Do not add one.
#
# DESIGN: fail closed by allowlist. Read-only Git subcommands are enumerated;
# ANYTHING else that reaches `git` is blocked, including subcommands invented
# after this file was written. A blocklist would silently miss those.
#
# `gh` IS BLOCKED ENTIRELY (Codex ruling R2/R1, 2026-08-15). An earlier version
# allowed a `gh` command if any argument equalled a read-only word, which was a
# real fail-open: `gh pr edit 1 --add-label view` and
# `gh issue close 1 --comment view` are mutating commands that carry the word
# `view` as DATA, and both were permitted. Matching words rather than command
# shape cannot be made safe, because any flag value is attacker- or
# accident-controlled. There is no current need for `gh` reads in this project.
# If one arises, do NOT reinstate word-scanning: enumerate explicit
# group/action pairs (e.g. `pr view`, `pr list`) positionally, reject every
# write-capable flag by name, and add bypass cases to the synthetic suite.
#
# COLLATERAL (accepted, by design): read-only forms of blocked subcommands are
# also blocked, because distinguishing `git branch` (lists) from `git branch -D`
# (deletes) requires flag analysis that fails open on anything unexpected.
# Use these permitted equivalents instead:
#   git branch            -> git for-each-ref --format='%(refname:short)' refs/heads
#   git branch --show-current / git rev-parse --abbrev-ref HEAD
#   git tag               -> git for-each-ref refs/tags
#   git remote -v         -> git config --get-regexp '^remote\.'   (blocked; use
#                            git ls-remote --get-url, which is permitted)
#   git stash list        -> git rev-parse --verify refs/stash
#
# If this guard blocks something genuinely read-only: REPORT IT. Do not work
# around it, and do not weaken this file to get past it.
#
# EXIT CODES: 2 = block (stderr is shown to Claude); 0 = allow.
# TESTING: feed synthetic JSON on stdin. This script only inspects text — it
# never executes the command it is given. Never test it with a real mutation.
# ---------------------------------------------------------------------------

set -uf -o pipefail

BLOCK_EXIT=2
ALLOW_EXIT=0

payload="$(cat 2>/dev/null || true)"

block() {
  printf 'BLOCKED by .claude/hooks/validate-no-commit.sh: %s\n' "$1" >&2
  printf 'No agent may stage, commit, push, merge, rebase, reset, restore, clean, stash, or change refs in this repository. The user owns Git publication (.ai-collaboration/STATE.md). There is no bypass — passing validation does not grant this authority.\n' >&2
  printf 'Read-only inspection is permitted: status, log, diff, show, rev-parse, for-each-ref, show-ref, ls-files, ls-remote, blame, describe, merge-base.\n' >&2
  printf 'If you believe this command is read-only, report the block; do not work around it.\n' >&2
  exit "$BLOCK_EXIT"
}

# --- extract the command text ---------------------------------------------
# parsed=1 -> we recovered the real command, so the executable is token 0 of
#             each segment and wrappers can be peeled.
# parsed=0 -> input was not parseable. Scan EVERY token position instead of
#             trusting the first one, because the command may start anywhere.
parsed=1
cmd=""
if command -v jq >/dev/null 2>&1; then
  cmd="$(printf '%s' "$payload" | jq -r '.tool_input.command // empty' 2>/dev/null || true)"
fi
if [ -z "$cmd" ]; then
  cmd="$(printf '%s' "$payload" | tr '\n' ' ' \
    | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\(\(\\.\|[^"\\]\)*\)".*/\1/p' 2>/dev/null || true)"
  # unescape the JSON string we just pulled out
  cmd="$(printf '%s' "$cmd" | sed -e 's/\\"/"/g' -e 's/\\n/ /g' -e 's/\\t/ /g' -e 's/\\\\/\\/g')"
fi
# Could not parse structured input: scan the raw payload instead (fail closed).
if [ -z "$cmd" ]; then
  cmd="$payload"
  parsed=0
fi

# Nothing that looks like git or gh anywhere: allow fast.
case "$cmd" in
  *git*|*gh*) ;;
  *) exit "$ALLOW_EXIT" ;;
esac

# --- read-only allowlists --------------------------------------------------
GIT_READONLY="log status show diff difftool blame describe shortlog grep
ls-files ls-tree ls-remote rev-parse rev-list cat-file for-each-ref show-ref
merge-base name-rev whatchanged count-objects check-ignore check-attr
verify-commit verify-tag verify-pack version help"

is_in_list() {
  local needle="$1" item
  shift
  for item in $*; do
    [ "$needle" = "$item" ] && return 0
  done
  return 1
}

strip_quotes() {
  local s="$1"
  s="${s%\"}"; s="${s#\"}"
  s="${s%\'}"; s="${s#\'}"
  printf '%s' "$s"
}

# Inspect one candidate executable ($1) with its following arguments.
# Blocks (exits 2) on a mutating invocation; returns 0 otherwise.
check_exe() {
  local exe base sub tok
  exe="$(strip_quotes "$1")"; shift
  base="${exe##*/}"; base="${base##*\\}"; base="${base%.exe}"

  case "$base" in
    git)
      sub=""
      while [ $# -gt 0 ]; do
        tok="$(strip_quotes "$1")"
        case "$tok" in
          -C|-c|--git-dir|--work-tree|--namespace|--exec-path|--super-prefix)
            shift 2 2>/dev/null || shift ;;   # option takes a separate value
          -*) shift ;;                        # --git-dir=x, --no-pager, etc.
          *) sub="$tok"; break ;;
        esac
      done
      [ -z "$sub" ] && block "bare or unparseable 'git' invocation"
      if ! is_in_list "$sub" $GIT_READONLY; then
        block "git $sub"
      fi
      ;;
    gh)
      # Blocked unconditionally. The GitHub CLI can push, merge, and change
      # repository settings, and a read-only word can appear as flag DATA in a
      # mutating command (see header). No word-scanning here — ever.
      block "gh $* (GitHub CLI is blocked entirely in this repository)"
      ;;
  esac
  return 0
}

# --- split into chained/piped segments and inspect each --------------------
normalised="$(printf '%s\n' "$cmd" | sed \
  -e 's/&&/\n/g' -e 's/||/\n/g' -e 's/|/\n/g' -e 's/;/\n/g' \
  -e 's/`/\n/g' -e 's/\$(/\n/g' \
  -e 's/(/\n/g' -e 's/)/\n/g' -e 's/{/\n/g' -e 's/}/\n/g' \
  -e 's/\&/\n/g' 2>/dev/null || printf '%s' "$cmd")"

while IFS= read -r segment; do
  [ -z "$segment" ] && continue

  # shellcheck disable=SC2086  # deliberate word splitting; globbing off via set -f
  set -- $segment
  [ $# -eq 0 ] && continue

  # Unparseable input: the command may begin at any token, so check them all.
  if [ "$parsed" -eq 0 ]; then
    while [ $# -gt 0 ]; do
      check_exe "$@"
      shift
    done
    continue
  fi

  # Peel wrappers, env assignments, and their flags until we reach a real exe.
  while [ $# -gt 0 ]; do
    tok="$(strip_quotes "$1")"
    base="${tok##*/}"; base="${base##*\\}"; base="${base%.exe}"
    case "$base" in
      *=*) shift ;;
      sudo|command|env|nohup|time|timeout|xargs|nice|stdbuf|winpty|eval|exec|then|else|do)
        shift
        # consume the wrapper's own flags/values (e.g. `bash -c`, `timeout 5`)
        while [ $# -gt 0 ]; do
          case "$(strip_quotes "$1")" in
            -*|/[cC]) shift ;;
            ''|*[!0-9]*) break ;;
            *) shift ;;
          esac
        done
        ;;
      bash|sh|zsh|dash|ksh|pwsh|powershell|cmd)
        shift
        while [ $# -gt 0 ]; do
          case "$(strip_quotes "$1")" in
            -*|/[cC]) shift ;;
            *) break ;;
          esac
        done
        ;;
      *) break ;;
    esac
  done
  [ $# -eq 0 ] && continue

  check_exe "$@"
done <<EOF
$normalised
EOF

exit "$ALLOW_EXIT"

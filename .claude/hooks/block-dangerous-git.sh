#!/usr/bin/env bash
# PreToolUse hook for Bash / run_command: block pushes to the protected branch and other
# destructive git commands. Supports Claude Code (.tool_input.command, exit 2 + stderr)
# and Antigravity (.toolCall.args.CommandLine, exit 0 + stdout JSON).
set -euo pipefail

PROTECTED_BRANCH=main

INPUT=$(cat)
if printf '%s' "$INPUT" | jq -e '.toolCall' >/dev/null 2>&1; then
  FORMAT=antigravity
  COMMAND=$(printf '%s' "$INPUT" | jq -r '.toolCall.args.CommandLine // empty')
else
  FORMAT=claude
  COMMAND=$(printf '%s' "$INPUT" | jq -r '.tool_input.command // empty')
fi
BASE_DIR=$(printf '%s' "$INPUT" | jq -r '.cwd // empty')
[ -n "$BASE_DIR" ] || BASE_DIR=$PWD

block() {
  local msg="BLOCKED: '$COMMAND' $1. The user has prevented you from doing this."
  if [ "$FORMAT" = antigravity ]; then
    jq -n --arg reason "$msg" '{decision: "deny", reason: $reason}'
    exit 0
  fi
  echo "$msg" >&2
  exit 2
}

current_branch() {
  git -C "$1" rev-parse --abbrev-ref HEAD 2>/dev/null || true
}

# is_protected <ref> <dir>: true when a push destination names the protected branch.
is_protected() {
  local ref=$1
  [ "$ref" = HEAD ] && ref=$(current_branch "$2")
  [ "$ref" = "$PROTECTED_BRANCH" ] || [ "$ref" = "refs/heads/$PROTECTED_BRANCH" ]
}

check_push() {
  local dir=$1 delete=0 remote="" refspecs=() word dst
  shift
  while [ "$#" -gt 0 ]; do
    word=$1
    shift
    case $word in
      --all | --mirror) block "pushes every branch, including $PROTECTED_BRANCH" ;;
      --delete | -d) delete=1 ;;
      --repo | -o | --push-option | --receive-pack | --exec) shift ;;
      -*) ;;
      *)
        if [ -z "$remote" ]; then remote=$word; else refspecs+=("$word"); fi
        ;;
    esac
  done

  if [ "${#refspecs[@]}" -eq 0 ]; then
    if is_protected HEAD "$dir"; then block "pushes the current branch, $PROTECTED_BRANCH"; fi
    return 0
  fi
  for word in "${refspecs[@]}"; do
    word=${word#+}
    if [ "$delete" -eq 1 ]; then dst=$word; else dst=${word##*:}; fi
    if is_protected "$dst" "$dir"; then block "pushes to $PROTECTED_BRANCH"; fi
  done
}

# check_segment <word>...: inspect one simple command.
check_segment() {
  local dir=$BASE_DIR word sub
  while [ "$#" -gt 0 ]; do
    case $1 in
      [A-Za-z_]*=*) shift ;;
      *) break ;;
    esac
  done
  [ "$#" -gt 0 ] || return 0
  [ "$(basename -- "$1")" = git ] || return 0
  shift

  while [ "$#" -gt 0 ]; do
    case $1 in
      -C)
        [ "$#" -ge 2 ] || return 0
        case $2 in /*) dir=$2 ;; *) dir=$dir/$2 ;; esac
        shift 2
        ;;
      -c | --git-dir | --work-tree | --namespace) shift 2 || return 0 ;;
      -*) shift ;;
      *) break ;;
    esac
  done
  [ "$#" -gt 0 ] || return 0
  sub=$1
  shift

  case $sub in
    push) check_push "$dir" "$@" ;;
    reset)
      for word in "$@"; do
        [ "$word" = --hard ] && block "discards uncommitted work (reset --hard)"
      done
      ;;
    clean)
      for word in "$@"; do
        case $word in
          --force) block "deletes untracked files (clean --force)" ;;
          --*) ;;
          -*f*) block "deletes untracked files (clean -f)" ;;
        esac
      done
      ;;
    branch)
      for word in "$@"; do
        case $word in
          --*) ;;
          -*D*) block "force-deletes a branch (branch -D)" ;;
        esac
      done
      ;;
    checkout | restore)
      for word in "$@"; do
        [ "$word" = . ] && block "discards changes in the working tree ($sub .)"
      done
      ;;
  esac
  return 0
}

# Split COMMAND into words and segments (on ; & | newline and parentheses), honoring quotes.
words=()
word=""
has_word=0
quote=""
flush_word() {
  if [ "$has_word" -eq 1 ]; then words+=("$word"); fi
  word=""
  has_word=0
}
flush_segment() {
  flush_word
  if [ "${#words[@]}" -gt 0 ]; then check_segment "${words[@]}"; fi
  words=()
}

i=0
len=${#COMMAND}
while [ "$i" -lt "$len" ]; do
  c=${COMMAND:$i:1}
  i=$((i + 1))
  if [ -n "$quote" ]; then
    if [ "$c" = "$quote" ]; then
      quote=""
    elif [ "$quote" = '"' ] && [ "$c" = '\' ] && [ "$i" -lt "$len" ]; then
      word+=${COMMAND:$i:1}
      i=$((i + 1))
    else
      word+=$c
    fi
    continue
  fi
  case $c in
    "'" | '"') quote=$c; has_word=1 ;;
    '\')
      if [ "$i" -lt "$len" ]; then word+=${COMMAND:$i:1}; i=$((i + 1)); fi
      has_word=1
      ;;
    ' ' | $'\t') flush_word ;;
    ';' | '&' | '|' | '(' | ')' | $'\n') flush_segment ;;
    *) word+=$c; has_word=1 ;;
  esac
done
flush_segment

if [ "$FORMAT" = antigravity ]; then
  printf '{"decision":"ask"}\n'
fi
exit 0

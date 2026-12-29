#!/usr/bin/env bash
# Runs the tree check on Haiku through the signed-in `claude` CLI.
#   tool/tree_check/run.sh [input file] [model] [lang]
# e.g. tool/tree_check/run.sh goals_1.txt   (default: all inputs)
set -e
cd "$(dirname "$0")/../.."
export TREE_MODEL="${2:-claude-haiku-5-5}"
export TREE_LANG="${3:-es}"
if [ -n "$1" ]; then export TREE_INPUT="$1"; fi
exec flutter test tool/tree_check/tree_check_test.dart

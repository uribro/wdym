#!/usr/bin/env bash
# wdym hook for Claude Code (UserPromptSubmit).
# Prints the wdym rules, which Claude Code adds to the context of each prompt.
# It does not read, change, or block the prompt.
cat "$(cd "$(dirname "$0")/.." && pwd)/RULES.md"

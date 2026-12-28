#!/usr/bin/env bash
for cmd in curl tree git gh uv ruff mise node claude codex; do
  if command -v "$cmd" >/dev/null; then
    echo "ok       $cmd -> $(command -v "$cmd")"
  else
    echo "MISSING  $cmd"
  fi
done
#!/usr/bin/env bash
# Keys prefixed STABLE_ invalidate downstream actions when they change.
# Keys without STABLE_ (volatile) do not — used for things like build time.
echo "STABLE_GIT_COMMIT $(git rev-parse --short HEAD 2>/dev/null || echo unknown)"
echo "BUILD_TIMESTAMP $(date -u +%s)"

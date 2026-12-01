#!/usr/bin/env bash
# RETIRED 2026-12-01. This script rsynced as root to a droplet that was compromised in November 2026.
# Cronwatch now releases through a built, checksummed artifact: build on the Mac, switch and health-check on
# argo-prod, automatic rollback. Procedure: docs/deployment.md
echo "retired: see docs/deployment.md (release.sh api|web)" >&2
exit 1

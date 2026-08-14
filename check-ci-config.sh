#!/bin/bash
set -e

WORKFLOW=".github/workflows/sparkucx-ci.yml"

# Ensure no hardcoded Sonar token
if grep -qE 'sonar\.login=[a-f0-9]{40}' "$WORKFLOW"; then
  echo "Hardcoded Sonar token found in $WORKFLOW"
  exit 1
fi

# Ensure Maven transfer listener flag is not duplicated
count=$(grep -c 'simpleLogger.log.org.apache.maven.cli.transfer.Slf4jMavenTransferListener=warn' "$WORKFLOW" || true)
if [ "$count" -gt 1 ]; then
  echo "Duplicated Maven transfer listener flag found in $WORKFLOW"
  exit 1
fi

#!/bin/bash
# Helper script to run bird CLI with stored credentials

CREDS_FILE="$HOME/.openclaw/credentials/twitter-cookies.json"

if [ ! -f "$CREDS_FILE" ]; then
  echo "❌ Credentials file not found: $CREDS_FILE"
  exit 1
fi

# Extract values without jq dependency
export AUTH_TOKEN=$(node -e "console.log(require('$CREDS_FILE').auth_token)")
export CT0=$(node -e "console.log(require('$CREDS_FILE').ct0)")

npx -y @steipete/bird "$@"

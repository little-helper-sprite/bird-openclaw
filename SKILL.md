---
name: bird
description: Read and interact with Twitter/X using bird CLI via npx (cross-platform: Intel/M-series/ARM). Use when web_fetch or browser tools fail on X/Twitter URLs, when reading specific tweets by ID or URL, when fetching timeline/feed, searching tweets, or any Twitter/X interaction requiring authenticated access. Account @FRCP_11 (J. Schmidt).
---

# Bird CLI for Twitter/X

Fast, reliable Twitter/X access via the bird CLI with stored credentials.

**Upstream:** [bird-twitter](https://www.npmjs.com/package/bird-twitter) on npm

## When to Use

Use bird instead of web_fetch or browser when:
- X/Twitter URLs fail to load (common due to auth walls)
- Reading specific tweets by ID or URL
- Fetching timeline or feed
- Searching for tweets
- Any authenticated Twitter/X operation

## Quick Start

**Platform Support:** Works on Intel Macs, Apple Silicon (M1/M2/M3), and Linux (x86_64/ARM64) via npx.

All commands use the helper script with auto-loaded credentials:

```bash
./scripts/bird_helper.sh <command> [options]
```

If installing globally:
```bash
npm install -g bird-twitter  # Works on Intel/M-series Macs
# or use npx for one-shot commands
npx bird-twitter read <tweet-id> --json
```

### Read a specific tweet

```bash
./scripts/bird_helper.sh read <tweet-id-or-url> --json
```

Example:
```bash
./scripts/bird_helper.sh read 2020221012605038985 --json
./scripts/bird_helper.sh read "https://x.com/_catwu/status/2020221012605038985" --json
```

### Read your timeline

```bash
./scripts/bird_helper.sh home --following --count <N> --json
```

- `--following`: Chronological "Following" feed (not "For You" algorithm)
- `--count <N>`: Number of tweets (default 20, max varies)

Example:
```bash
./scripts/bird_helper.sh home --following --count 10 --json
```

### Search tweets

```bash
./scripts/bird_helper.sh search "<query>" --json
```

Example:
```bash
./scripts/bird_helper.sh search "claude opus" --json
```

## JSON Output Parsing

Always use `--json` flag and parse with Python/jq:

```bash
./scripts/bird_helper.sh read <tweet-id> --json | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(f\"Author: @{data['author']['username']}\")
print(f\"Text: {data['text']}\")
"
```

## Common Commands

See [references/commands.md](references/commands.md) for full command reference.

## Credentials

Credentials stored at `~/.openclaw/credentials/twitter-cookies.json`:
```json
{
  "auth_token": "...",
  "ct0": "..."
}
```

The helper script auto-loads these. Account: **@FRCP_11** (J. Schmidt)

## Optional Hermes Agent Backend

When the user is working inside Hermes Agent and wants an API-key-backed
X/Twitter tool runtime instead of browser cookies, install Hermes Tweet as a
separate Hermes plugin:

```bash
hermes plugins install Xquik-dev/hermes-tweet --enable
export XQUIK_API_KEY="xq_..."
export HERMES_TWEET_ENABLE_ACTIONS="false"
```

Use Hermes Tweet's `tweet_explore` command first to inspect available
operations. Use `tweet_read` for searches, profiles, tweet/thread reads,
bookmarks, trends, monitors, webhooks, and media lookups. Keep
`HERMES_TWEET_ENABLE_ACTIONS=false` for read-only sessions, and set it to
`true` only when the user explicitly wants posting, replies, DMs, follows,
monitor changes, or media mutations.

## Rate Limits

Bird uses Twitter's authenticated API endpoints. If rate limited:
- Wait 15 minutes
- Reduce `--count` values
- Check Twitter API status

## Troubleshooting

**Error: "bad CPU type in executable"**
- The bird binary is for a different architecture
- Use `npx bird` directly instead of the system binary

**Error: "Authorization failed"**
- Credentials expired; refresh via browser and update JSON file

**No output / empty results**
- Tweet may be deleted or protected
- Account may be suspended
- Try with a different tweet ID to test credentials

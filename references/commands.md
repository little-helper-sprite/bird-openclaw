# Bird CLI Command Reference

Complete reference for bird CLI commands via `bird_helper.sh`.

## Platform Support

Works on **Intel Macs**, **Apple Silicon Macs** (M1/M2/M3), and **Linux** (x86_64/ARM64).

Installation via npm works cross-platform:
```bash
npm install -g @steipete/bird  # Intel/M-series Macs
npx @steipete/bird             # One-shot (any platform)
```

## Reading & Viewing

### Read a specific tweet
```bash
./scripts/bird_helper.sh read <tweet-id-or-url> [--json]
```

Shorthand (auto-detects read):
```bash
./scripts/bird_helper.sh <tweet-id-or-url> [--json]
```

### View tweet replies
```bash
./scripts/bird_helper.sh replies <tweet-id-or-url> [--json]
```

### View full thread
```bash
./scripts/bird_helper.sh thread <tweet-id-or-url> [--json]
```

## Timelines & Feeds

### Your home timeline (For You)
```bash
./scripts/bird_helper.sh home [--count <N>] [--json]
```

### Following feed (chronological)
```bash
./scripts/bird_helper.sh home --following [--count <N>] [--json]
```

### User's tweets
```bash
./scripts/bird_helper.sh user-tweets <username> [--count <N>] [--json]
```

### List timeline
```bash
./scripts/bird_helper.sh list-timeline <list-id-or-url> [--count <N>] [--json]
```

## Search & Discovery

### Search tweets
```bash
./scripts/bird_helper.sh search "<query>" [--count <N>] [--json]
```

### Mentions
```bash
./scripts/bird_helper.sh mentions [--count <N>] [--json]
```

### Trending topics
```bash
./scripts/bird_helper.sh trending [--json]
```

## Bookmarks & Likes

### View bookmarks
```bash
./scripts/bird_helper.sh bookmarks [--count <N>] [--json]
```

### Remove bookmark
```bash
./scripts/bird_helper.sh unbookmark <tweet-id-or-url>
```

### View likes
```bash
./scripts/bird_helper.sh likes [--username <username>] [--count <N>] [--json]
```

## Social

### Follow user
```bash
./scripts/bird_helper.sh follow <username-or-id>
```

### Unfollow user
```bash
./scripts/bird_helper.sh unfollow <username-or-id>
```

### View following
```bash
./scripts/bird_helper.sh following [--username <username>] [--count <N>] [--json]
```

### View followers
```bash
./scripts/bird_helper.sh followers [--username <username>] [--count <N>] [--json]
```

## Account Info

### Who am I?
```bash
./scripts/bird_helper.sh whoami
```

Shows the logged-in account for the configured cookies.

### User profile info
```bash
./scripts/bird_helper.sh about <username> [--json]
```

## Posting (use with caution)

### Post a tweet
```bash
./scripts/bird_helper.sh tweet "<text>"
```

### Reply to tweet
```bash
./scripts/bird_helper.sh reply <tweet-id-or-url> "<text>"
```

**Note:** Posting and replying should be done only after explicit user approval.
Show the logged-in account, target tweet, exact text or media, and cleanup step
before running either command.

## Optional TweetClaw Companion

Use this Bird skill for local CLI reads and simple account actions. If the
workflow needs OpenClaw plugin inspection, follower export, media upload or
download, direct messages, monitor setup, webhooks, or giveaway draws, install
TweetClaw separately:

```bash
openclaw plugins install npm:@xquik/tweetclaw
openclaw plugins inspect tweetclaw --runtime --json
```

## Common Options

- `--json`: Output as JSON (recommended for parsing)
- `--json-full`: Include raw API response
- `--count <N>`: Number of results (default varies by command, typically 20)
- `--plain`: Plain output (no emoji, no color)
- `--no-color`: Disable ANSI colors

## Examples

**Read a tweet and extract author + text:**
```bash
./scripts/bird_helper.sh read 2020221012605038985 --json | python3 -c "
import sys, json
d = json.load(sys.stdin)
print(f\"@{d['author']['username']}: {d['text']}\")
"
```

**Get latest 5 tweets from following feed:**
```bash
./scripts/bird_helper.sh home --following --count 5 --json
```

**Search for recent tweets about a topic:**
```bash
./scripts/bird_helper.sh search "claude opus 4.6" --count 10 --json
```

**Check who you're logged in as:**
```bash
./scripts/bird_helper.sh whoami
```

## Rate Limiting

Bird respects Twitter's rate limits. If you hit a limit:
- Wait 15 minutes before retrying
- Reduce `--count` values
- Spread requests over time

Typical limits:
- Timeline reads: 180 requests / 15 min
- User lookups: 900 requests / 15 min
- Search: 180 requests / 15 min

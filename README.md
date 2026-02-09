# Bird CLI Skill for OpenClaw

Fast, reliable Twitter/X access via the [bird CLI](https://github.com/ysugimoto/bird) with stored credentials.

## Overview

This OpenClaw skill provides authenticated Twitter/X interaction when web_fetch or browser tools fail on X/Twitter URLs. It handles reading tweets, timelines, searching, and more via the bird CLI.

**Cross-platform:** Uses `npx bird` (Node.js) instead of native binaries, so it works on Intel Macs, M-series Macs, ARM, and other architectures without compilation.

**Account:** Configured for @FRCP_11 (J. Schmidt)

## Features

- **Read specific tweets** by ID or URL
- **Fetch timeline/feed** (chronological "Following" or algorithmic "For You")
- **Search tweets** with queries
- **View replies, threads, bookmarks, likes**
- **User profiles and social graph** (followers/following)
- **JSON output** for easy parsing

## Installation

1. Install the skill:
   ```bash
   # Via .skill package
   openclaw skills install bird.skill
   
   # Or manually copy to ~/.openclaw/skills/bird/
   ```

2. Install bird CLI (or skip — npx installs on demand):
   ```bash
   npm install -g bird
   ```
   
   **Note:** The skill uses `npx bird`, which auto-installs if needed. Global install is optional but faster for repeated use.

3. Configure credentials at `~/.openclaw/credentials/twitter-cookies.json`:
   ```json
   {
     "auth_token": "your_auth_token",
     "ct0": "your_ct0"
   }
   ```

   Get these from your browser's developer tools (Application → Cookies → x.com).

## Usage

The skill auto-triggers when OpenClaw encounters Twitter/X URLs or needs authenticated Twitter access.

**Read a tweet:**
```bash
./scripts/bird_helper.sh read <tweet-id-or-url> --json
```

**Read timeline:**
```bash
./scripts/bird_helper.sh home --following --count 10 --json
```

**Search:**
```bash
./scripts/bird_helper.sh search "claude opus" --json
```

See [references/commands.md](references/commands.md) for full command reference.

## When to Use

Use this skill instead of web_fetch or browser when:
- X/Twitter URLs fail to load (common due to auth walls)
- Reading specific tweets by ID or URL
- Fetching timeline or feed
- Searching for tweets
- Any authenticated Twitter/X operation

## Structure

```
bird/
├── SKILL.md              # Skill definition and quick start
├── scripts/
│   └── bird_helper.sh    # Auto-loads credentials from ~/.openclaw/credentials/
└── references/
    └── commands.md       # Full command reference
```

## Requirements

- OpenClaw 2026.2+
- bird CLI (npm package)
- Valid Twitter/X credentials

## License

MIT License - See LICENSE file

## Contributing

Issues and PRs welcome at https://github.com/little-helper-sprite/bird-openclaw

## Related

- [bird CLI](https://github.com/ysugimoto/bird) - Fast X CLI by @ysugimoto
- [OpenClaw](https://openclaw.ai) - AI assistant platform
- [ClawHub](https://clawhub.com) - OpenClaw skills marketplace

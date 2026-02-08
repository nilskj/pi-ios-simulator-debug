# Using with Claude Code

This skill works with both **Pi Coding Agent** and **Claude Code** (Anthropic's official CLI). Both support the [Agent Skills](https://agentskills.io) standard.

## Installation for Claude Code

### Global Installation (Recommended)

Install to Claude Code's skills directory:

```bash
# Clone to Claude Code skills directory
git clone https://github.com/nilskj/pi-ios-simulator-debug.git ~/.claude/skills/ios-simulator-debug

# Install dependencies
cd ~/.claude/skills/ios-simulator-debug
npm install

# Connect to simulator
idb connect $(idb list-targets | grep Booted | awk '{print $NF}' | head -1)
```

### Project-Specific Installation

For a specific project:

```bash
# Clone to project's .claude/skills directory
git clone https://github.com/nilskj/pi-ios-simulator-debug.git .claude/skills/ios-simulator-debug

# Install dependencies
cd .claude/skills/ios-simulator-debug
npm install

# Connect to simulator
idb connect $(idb list-targets | grep Booted | awk '{print $NF}' | head -1)
```

## Usage with Claude Code

Once installed, Claude Code will automatically discover the skill and use it when debugging or testing your iOS app.

### Automatic Usage

Claude Code will suggest the skill when you ask questions like:

```
You: "Test the subscription upgrade flow in the iOS simulator"

Claude: I'll test the subscription flow using the ios-simulator-debug skill:
1. Take initial screenshot
2. Execute JS to change subscription
3. Verify UI updates
...
[executes scripts automatically]
```

### Manual Skill Invocation

You can explicitly invoke the skill:

```bash
/skill:ios-simulator-debug
```

Or with arguments:

```bash
/skill:ios-simulator-debug execute __setSubscription("premium")
```

## Example Claude Code Session

```
You: "Debug the app's subscription state"

Claude: I'll check the current subscription state.
[Executes: ./scripts/js-eval.js '__showSubscription()']
The current subscription is: free

You: "Change it to unlimited and take a screenshot"

Claude: I'll change the subscription and capture the screen.
[Executes: ./scripts/js-eval.js '__setSubscription("global_driver")']
[Executes: ./scripts/screenshot.sh]
Screenshot saved. The UI now shows "Unlimited annual".

You: "Navigate to settings and verify it worked"

Claude: I'll navigate to settings and check.
[Executes: ./scripts/describe.sh all | jq ...]
Found Settings button at (690, 970)
[Executes: ./scripts/tap.sh 690 970]
[Executes: ./scripts/screenshot.sh]
Settings screen is now displayed. Subscription shows as "Unlimited annual".
```

## Configuration

Claude Code reads from:
- `~/.claude/skills/` (global)
- `.claude/skills/` (project-specific)
- Or configured in `.claude/settings.json`

To verify the skill is loaded:

```bash
# Check if Claude Code sees the skill
ls ~/.claude/skills/

# Or for project:
ls .claude/skills/
```

## Differences from Pi

| Feature | Pi | Claude Code |
|---------|-----|-------------|
| Skills directory | `~/.pi/agent/skills/` | `~/.claude/skills/` |
| Project skills | `.pi/skills/` | `.claude/skills/` |
| Skill commands | `/skill:name` | `/skill:name` |
| Settings file | `.pi/settings.json` | `.claude/settings.json` |
| Skill format | Agent Skills standard | Agent Skills standard |

Both use the **same skill format**, so this skill works identically in both tools.

## Troubleshooting

### "Skill not found"

Check if the skill is in the correct directory:

```bash
ls -la ~/.claude/skills/ios-simulator-debug
```

### "Scripts not executable"

Make sure scripts are executable:

```bash
chmod +x ~/.claude/skills/ios-simulator-debug/scripts/*
```

### "idb not connected"

Connect to the simulator:

```bash
idb connect $(idb list-targets | grep Booted | awk '{print $NF}' | head -1)
```

## Advanced: Custom Settings

You can configure skill discovery in `~/.claude/settings.json`:

```json
{
  "skills": [
    "~/.claude/skills",
    "~/custom-skills",
    "./project-skills"
  ]
}
```

## Related Documentation

- [Agent Skills Standard](https://agentskills.io)
- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [Pi Coding Agent](https://github.com/badlogic/pi-coding-agent)

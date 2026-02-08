# iOS Simulator Debug Skill

> **Complete debugging toolkit** for React Native apps on iOS Simulator. Execute JavaScript, automate UI interactions, inspect elements, and control the simulator—all from the command line.

[![Pi Agent](https://img.shields.io/badge/Pi-Coding%20Agent-blue)](https://github.com/badlogic/pi-coding-agent)
[![Claude Code](https://img.shields.io/badge/Claude-Code-purple)](https://docs.anthropic.com/claude-code)
[![Agent Skills](https://img.shields.io/badge/Agent-Skills-green)](https://agentskills.io)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

**Works with:** [Pi Coding Agent](https://github.com/badlogic/pi-coding-agent) · [Claude Code](https://docs.anthropic.com/claude-code) · Any [Agent Skills](https://agentskills.io) compatible tool

## Features

🎯 **JavaScript Execution** via Chrome DevTools Protocol
- Execute any JS in your running React Native app
- Call debug functions (`__setSubscription`, etc.)
- Instant feedback from WebSocket connection

🖱️ **UI Automation** via Facebook's `idb`
- Tap, swipe, and type
- Take screenshots
- Inspect accessibility tree
- Find element coordinates

🌍 **Simulator Control**
- Set GPS location
- Change appearance (dark/light)
- Press hardware buttons
- Manage app lifecycle

## Installation

### Prerequisites

- React Native app running with Metro bundler (`pnpm ios` or similar)
- [idb (iOS Development Bridge)](https://fbidb.io/) installed:
  ```bash
  brew tap facebook/fb
  brew install idb-companion
  pip3 install fb-idb
  ```

### For Pi Coding Agent

```bash
# Global install
git clone https://github.com/nilskj/pi-ios-simulator-debug.git ~/.pi/agent/skills/ios-simulator-debug

# Or project-specific
git clone https://github.com/nilskj/pi-ios-simulator-debug.git .pi/skills/ios-simulator-debug

# Install dependencies
cd ~/.pi/agent/skills/ios-simulator-debug  # or .pi/skills/ios-simulator-debug
npm install
```

### For Claude Code

```bash
# Global install
git clone https://github.com/nilskj/pi-ios-simulator-debug.git ~/.claude/skills/ios-simulator-debug

# Or project-specific
git clone https://github.com/nilskj/pi-ios-simulator-debug.git .claude/skills/ios-simulator-debug

# Install dependencies
cd ~/.claude/skills/ios-simulator-debug  # or .claude/skills/ios-simulator-debug
npm install
```

**📖 See [CLAUDE-CODE.md](CLAUDE-CODE.md) for detailed Claude Code instructions**

### Connect to Simulator

```bash
# Connect idb to your running simulator (one-time per boot)
idb connect $(idb list-targets | grep Booted | awk '{print $NF}' | head -1)
```

## Quick Start

```bash
cd ~/.pi/agent/skills/ios-simulator-debug  # or ~/.claude/skills/ios-simulator-debug

# Execute JavaScript
./scripts/js-eval.js '2 + 2'
./scripts/js-eval.js '__setSubscription("global_driver")'

# Take screenshot
./scripts/screenshot.sh

# Inspect UI
./scripts/describe.sh all | jq '.[] | select(.type == "Button")'

# Tap element
./scripts/tap.sh 200 400

# Set GPS location
./scripts/location.sh 37.7749 -122.4194  # San Francisco
```

## Usage

### JavaScript Execution

Execute any JavaScript expression in your running React Native app:

```bash
./scripts/js-eval.js '<expression>'
```

**Examples:**
```bash
# Math
./scripts/js-eval.js '2 + 2'  # => 4

# Access global functions
./scripts/js-eval.js 'Object.keys(globalThis).filter(k => k.startsWith("__"))'

# Custom debug functions (if you've exposed them)
./scripts/js-eval.js '__showSubscription()'
./scripts/js-eval.js '__setSubscription("premium")'
```

### UI Automation

**Screenshots:**
```bash
./scripts/screenshot.sh                      # Auto-named in /tmp
./scripts/screenshot.sh ~/Desktop/app.png    # Custom path
```

**Inspect Elements:**
```bash
# Get full accessibility tree
./scripts/describe.sh all

# Find buttons
./scripts/describe.sh all | jq '.[] | select(.type == "Button") | {label: .AXLabel, frame}'

# Find specific element
./scripts/describe.sh all | jq '.[] | select(.AXLabel == "Settings")'

# Get element at coordinates
./scripts/describe.sh 200 400
```

**Tap & Swipe:**
```bash
./scripts/tap.sh 200 400              # Quick tap
./scripts/tap.sh 200 400 1.0          # Long press (1 sec)
./scripts/swipe.sh 200 600 200 200   # Swipe up
./scripts/swipe.sh 100 400 500 400   # Swipe right
```

**Text Input:**
```bash
./scripts/type.sh "Hello World"
```

**Hardware Buttons:**
```bash
./scripts/button.sh HOME
./scripts/button.sh LOCK
./scripts/button.sh SIRI
```

### Simulator Control

**GPS Location:**
```bash
./scripts/location.sh 37.7749 -122.4194   # San Francisco
./scripts/location.sh 34.0522 -118.2437   # Los Angeles
./scripts/location.sh 51.5074 -0.1278     # London
```

**Appearance:**
```bash
xcrun simctl ui booted appearance dark
xcrun simctl ui booted appearance light
```

**App Lifecycle:**
```bash
xcrun simctl launch booted com.your.bundleid
xcrun simctl terminate booted com.your.bundleid
curl -s "http://localhost:8081/reload"  # Hot reload Metro
```

## Complete Example

```bash
# 1. Take initial screenshot
./scripts/screenshot.sh before.png

# 2. Inspect UI to find element coordinates
./scripts/describe.sh all | jq '.[] | select(.AXLabel == "Settings") | .frame'
# Output: {"x": 30, "y": 100, "width": 100, "height": 50}

# 3. Tap the Settings button (center = x+width/2, y+height/2)
./scripts/tap.sh 80 125

# 4. Change app state via JavaScript
./scripts/js-eval.js '__setSubscription("premium")'

# 5. Verify UI updated
./scripts/describe.sh all | jq '.[] | select(.AXLabel | contains("Premium"))'

# 6. Take final screenshot
./scripts/screenshot.sh after.png

# 7. Test location-based feature
./scripts/location.sh 37.7749 -122.4194
```

## Exposing Debug Functions in Your App

To use custom debug functions like `__setSubscription()`, expose them in your React Native app:

```javascript
// In your app initialization (e.g., App.tsx or index.js)
if (__DEV__) {
  global.__setSubscription = (tier) => {
    subscriptionService.setTier(tier);
    console.log(`[DEBUG] Subscription set to: ${tier}`);
  };

  global.__showSubscription = () => {
    const tier = subscriptionService.getCurrentTier();
    console.log(`[DEBUG] Current subscription: ${tier}`);
    return tier;
  };

  global.__customDebugFunction = (arg) => {
    // Your debug logic
    return result;
  };
}
```

Then call them:
```bash
./scripts/js-eval.js '__setSubscription("premium")'
./scripts/js-eval.js '__customDebugFunction("test")'
```

## Use with Pi Agent / Claude Code

Once installed, Pi or Claude Code will automatically discover this skill and suggest it when debugging or testing your iOS app.

**Example interaction:**
```
You: "Test the subscription upgrade flow"

Agent: I'll test the subscription flow:
1. Take initial screenshot
2. Navigate to subscription screen
3. Change subscription tier
4. Verify UI updates
[executes scripts automatically]
```

**Manual invocation:**
```bash
/skill:ios-simulator-debug
/skill:ios-simulator-debug execute __setSubscription("premium")
```

## How It Works

1. **JavaScript Execution**: Connects to Metro bundler's WebSocket debugger endpoint (`/inspector/debug`) and evaluates expressions via Chrome DevTools Protocol

2. **UI Automation**: Uses Facebook's `idb` (iOS Development Bridge) to:
   - Send touch events to the simulator
   - Query accessibility tree for UI inspection
   - Take screenshots
   - Control hardware buttons

3. **Simulator Control**: Uses Apple's `xcrun simctl` for appearance and `idb` for GPS

## Troubleshooting

**"Could not connect to Metro"**
- Ensure Metro bundler is running: `pnpm ios` or similar
- Check it's accessible: `curl http://localhost:8081/json`

**"No udid provided and there no companions"**
- Connect to simulator: `idb connect <UDID>`
- Find UDID: `idb list-targets | grep Booted`

**"WebSocket timeout"**
- App may have reloaded. Re-run the command.
- Check Metro logs for errors

**Tap/swipe not working**
- Verify coordinates with `./scripts/describe.sh all`
- Ensure element is visible and enabled
- Take screenshot first to confirm layout

## Files

```
ios-simulator-debug/
├── README.md              # This file
├── SKILL.md               # Skill definition & detailed docs
├── CLAUDE-CODE.md         # Claude Code specific instructions
├── package.json           # npm dependencies
└── scripts/
    ├── js-eval.js         # Execute JavaScript via WebSocket
    ├── tap.sh             # Tap at coordinates
    ├── swipe.sh           # Swipe gesture
    ├── type.sh            # Type text
    ├── button.sh          # Press hardware buttons
    ├── screenshot.sh      # Take screenshot
    ├── describe.sh        # Inspect UI elements
    └── location.sh        # Set GPS location
```

## Contributing

Contributions welcome! Please:
1. Fork the repo
2. Create a feature branch
3. Test your changes
4. Submit a PR

## License

MIT License - see [LICENSE](LICENSE) file

## Credits

- Built for [Pi Coding Agent](https://github.com/badlogic/pi-coding-agent) and [Claude Code](https://docs.anthropic.com/claude-code)
- Uses [idb (iOS Development Bridge)](https://fbidb.io/) by Facebook
- Uses Chrome DevTools Protocol for JavaScript execution
- Follows [Agent Skills](https://agentskills.io) standard

## Related

- [Agent Skills Standard](https://agentskills.io)
- [Pi Coding Agent](https://github.com/badlogic/pi-coding-agent)
- [Claude Code](https://docs.anthropic.com/claude-code)
- [idb Documentation](https://fbidb.io/docs/overview)
- [Chrome DevTools Protocol](https://chromedevtools.github.io/devtools-protocol/)

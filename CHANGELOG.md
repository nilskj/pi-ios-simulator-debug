# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-02-08

### Added
- JavaScript execution via Chrome DevTools Protocol WebSocket
- UI automation with Facebook's idb:
  - `tap.sh` - Tap at coordinates
  - `swipe.sh` - Swipe gestures
  - `type.sh` - Text input
  - `button.sh` - Hardware button presses
  - `screenshot.sh` - Take screenshots
  - `describe.sh` - Inspect accessibility tree
  - `location.sh` - Set GPS location
- Complete documentation and examples
- Pi skill definition (SKILL.md)

### Fixed
- WebSocket connection bug: Use correct device ID format (without `-1` suffix)

### Technical Details
- Uses `webSocketDebuggerUrl` from Metro's `/json` endpoint
- Tested on iPhone 17 Pro simulator with iOS 26.1
- React Native Bridgeless support confirmed

# Grok Usage

A Mac menu bar app for the weekly Grok pool. There is no Dock icon, and you do not need to open Xcode.

The menu bar shows the shared weekly percent, whether that pace is ahead of or behind an even burn, and the reset. Next to it:

- **Grok Bot** is its own weekly allowance, read from the Grok Bot app on this Mac when that app is signed in.
- **Build, Chat, API, Imagine, Tasks, and App Builder** are shares of that one weekly pool. Each of those rows stays visible. A missing percent is 0%. Any other product in the billing reply is added after them.
- The menu lists every share, including the zeros.
- The monthly included allowance, in dollars, sits under those shares.

## Run it

On a Mac, from this folder. Apple's Command Line Tools are enough; the Xcode app is not required.

```bash
./scripts/build.sh
./scripts/run.sh
```

The first command builds `build/GrokUsage.app`. The second opens it, and the weekly percent appears in the menu bar.

If `swift` is missing, install the Command Line Tools once:

```bash
xcode-select --install
```

`grok login` has to have been run on this Mac. The app reads `~/.grok/auth.json` (or `GROK_HOME` / `GROK_AUTH_PATH`) and does not copy the token into the saved usage snapshot.

Grok Bot appears when `~/Library/Application Support/Grok Bot/sand-secrets.json` exists. The login stays in that file and in the login keychain item `Grok Bot Safe Storage`. The snapshot stores the percent and the reset, not the token.

To run the pace, billing, and Grok Bot parsing tests:

```bash
swift test
```

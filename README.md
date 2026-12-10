# yuvi scripts

Scripts used by the **Yuvi** loader. Names/credits rebranded to `yuvi`.

| file | used for |
|---|---|
| `lua/infiniteyield.lua` | Infinite Yield admin GUI (credits row rebranded) |
| `lua/anti-afk.lua` | anti-AFK |
| `lua/possfling.lua` | fling GUI |
| `lua/fly-r15-pc.lua` | R15 fly (PC) |
| `lua/fly-r15-mobile.lua` | R15 fly (mobile) |

Raw URLs: `https://raw.githubusercontent.com/dantesingh2001-boop/yuvi-scripts/main/lua/<file>`

`lua/misc-pastefy.lua` is the (obfuscated, WeAreDevs) blob the loader used to pull
from `pastefy.app/FDEzlLQa` — moved here so nothing points at a third-party paste.

## builds
| file | notes |
|---|---|
| `builds/4KT.lua` | **the one to load** - welder + powder + angoor in a single file, base64 payload |
| `builds/YUVI_OFFLINE.lua` | old offline build: all scripts embedded, no network, no password gate |
| `builds/YUVI_LINKED.lua` | old build, pulls the 6 scripts from this repo |

Load it with:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/dantesingh2001-boop/yuvi-scripts/master/builds/4KT.lua"))()
```

## lua/tools (mirrored for the angoor section)
The angoor build used to pull these from third-party hosts at click time. They are
mirrored here so the build's own fetch shim can serve them (raw.githubusercontent.com
/dantesingh2001-boop is the only non-Roblox host it allows):

| file | used by |
|---|---|
| `lua/tools/f3x.lua` | F3X building tools |
| `lua/tools/wallwalker.lua` | wall walk |
| `lua/tools/console.lua` | console |
| `lua/tools/dexplusplus.lua`, `lua/tools/dex.lua` | Dex explorer |
| `lua/tools/simplespy.lua` | SimpleSpy remote spy |
| `lua/tools/audiologger.lua`, `lua/tools/animationlogger.lua` | loggers |
| `lua/tools/cobalt.luau` | Cobalt |

## powder: beacon / remote control removed
The powder build identified script users by playing an obscure animation at a
signature speed on your own character (Core priority, weight 0.005), and accepted
freeze / ban style commands encoded in the same channel. Neutralised in the build:

| function | now |
|---|---|
| `maintainLocalScriptBeacon` | returns immediately - nothing is broadcast, so no other copy can spot this client |
| `inspectPlayerBeaconTracks` | returns nil - no player is classified as a script user (no tags, no "users online" list) |
| `handleIncomingOwnerCommand` | returns immediately - no remote command is applied |
| `checkSavedBanState` | returns false - a ban written by another client cannot lock this one |
| `applyOwnerFreezeState` | freeze requests are ignored |

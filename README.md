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
| `builds/YUVI_OFFLINE.lua` | all scripts embedded, no network, no password gate |
| `builds/YUVI_LINKED.lua` | same build, pulls the 6 scripts from this repo |

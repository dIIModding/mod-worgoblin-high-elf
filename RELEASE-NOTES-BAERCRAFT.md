# Baercraft custom-races release

Main changes versus the uploaded fork:
- completed Mag'har Race 14 / RaceMask 8192 wiring
- Mag'har Orc-compatible class, weapon, armor, language and start data
- separate Mag'har racial skill line/spells
- Playerbots Race 14 support
- fixed DBC/CSV synchronization for changed character appearance/start datasets
- fixed duplicate merged SQL composite keys discovered during final audit
- fixed current AzerothCore `OnPlayerResurrect(..., bool&)` hook signature
- regenerated Core and Playerbots patches in clean `git apply` format
- fixed Mag'har GM race label (no Goblin fall-through)
- Worgen Two Forms / combat form / Running Wild C++ integration
- ARAC server gate default OFF, with optional patch-A CharBaseInfo overlay for client UI
- Fly Anywhere default OFF but config-switchable using fly-capable AreaTable in patch-A plus server gate
- original upstream patch-J preserved byte-for-byte and no generated patch-J variants

Static validation does not replace runtime testing. The release should be tested on a fresh database/client with at least one character per custom race/class combination and, for Playerbots, bot creation/equipment/leveling smoke tests.


## V5 packaging cleanup
- Removed obsolete generated client-profile/source directories from intermediate builds.
- The only patch-J tree is the original upstream `data/Optional/patch-J.MPQ/`, verified byte-for-byte.
- ARAC client support remains an optional **patch-A** `CharBaseInfo.dbc` overlay.
- All maintained custom-race client work remains in `data/patch-A.MPQ/` (plus the optional patch-A ARAC overlay).

## v5.2 database installer

- Added `data/sql/db-world/install.sql` as the single required world-database installer.
- Added `data/sql/db-world/install-extras.sql` for optional extra content.
- The required installer combines all maintained `dbc/` and `base/` SQL files in a deterministic order.
- Updated installation documentation to remove the obsolete SQL path from the original merged module.

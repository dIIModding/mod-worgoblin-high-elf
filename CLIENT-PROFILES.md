# Client layout: patch-A maintained; original patch-J preserved untouched

## patch-A.MPQ (maintained source)
`data/patch-A.MPQ/` is the maintained client source directory for this fork.
Pack it as `patch-A.MPQ` for the WoW 3.3.5a client and copy its `DBFilesClient` DBCs to the server `Data/dbc` directory.

The default A profile is:
- custom races enabled (Goblin, Worgen, High Elf, Mag'har)
- normal/non-ARAC race/class combinations
- fly-capable AreaTable present so `FlyAnywhere.Enable` can be gated server-side

### ARAC
ARAC cannot be switched completely by server config alone because the character-creation race/class matrix is client-side DBC data.

Default / recommended:
- leave `data/patch-A.MPQ/DBFilesClient/CharBaseInfo.dbc` as shipped
- `ARAC.Enable = 0`

To enable ARAC:
1. overlay `data/Optional/patch-A-ARAC-overlay/DBFilesClient/CharBaseInfo.dbc` onto `data/patch-A.MPQ/DBFilesClient/CharBaseInfo.dbc`
2. rebuild/repack patch-A.MPQ
3. copy that same CharBaseInfo.dbc to server `Data/dbc`
4. set `ARAC.Enable = 1`

To disable ARAC again, restore the default `CharBaseInfo.dbc` from the repository and set `ARAC.Enable = 0`.

## Fly Anywhere
`patch-A` intentionally contains the fly-capable AreaTable used by the merged upstream mod. The module's server hook is the authority:
- `FlyAnywhere.Enable = 0`: custom hook denies flying outside Outland (530) and Northrend (571), after which normal core checks still apply.
- `FlyAnywhere.Enable = 1`: custom hook does not block other maps; the fly-capable AreaTable in A lets normal checks proceed there.

This design makes Fly Anywhere switchable in the server config without changing patch-J.

## Original patch-J.MPQ (untouched)
`data/Optional/patch-J.MPQ/` is preserved byte-for-byte from the upstream repository. This fork does not modify it and does not generate replacement patch-J profiles.

Upstream patch-J is a rollback/compatibility patch: it contains stock-like AreaTable/Taxi DBCs, a non-ARAC CharBaseInfo and an Interface override that can hide custom races. It is therefore NOT required for the normal Baercraft setup and is not used to enable ARAC.

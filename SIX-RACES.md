# Six-race expansion

This build adds six playable races while preserving the existing Worgen/Goblin/High Elf/Mag'har implementation.

| ID | Race | Faction | Stable gameplay base | RaceMask |
|---:|---|---|---|---:|
| 25 | Taunka | Horde | Tauren | 16777216 |
| 26 | Broken | Alliance | Draenei | 33554432 |
| 27 | Forest Troll | Horde | Troll | 67108864 |
| 28 | Dark Iron Dwarf | Alliance | Dwarf | 134217728 |
| 29 | Dark Troll | Horde | Troll | 268435456 |
| 30 | Frostborn | Alliance | Dwarf | 536870912 |

IDs 15-24 were deliberately not used: the inherited client DBC already contains NPC race records in that range. Overwriting them would recreate exactly the kind of hidden DBC collision that caused problems during the Mag'har work.

The first expansion build deliberately inherits the proven base-race racial mechanics, class set, start data, equipment eligibility, reputation masks and barber data. CharacterCreate contains new lore descriptions and themed racial summaries. Custom unique spell mechanics can be layered on after runtime validation without destabilizing the base race wiring.

The included `custom-races-overview.png` is public/project artwork and a visual design reference. The in-client race buttons currently use the compatible base-race icon coordinates, avoiding an untested BLP atlas replacement.

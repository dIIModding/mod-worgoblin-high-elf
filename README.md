# Purpose

This repository merges and maintains several AzerothCore custom-race and DBC-dependent modifications in a single compatible module.

The project originally combined the Worgoblin and AzerothCore High Elf modules together with several other DBC-dependent modifications. Since modules that modify the same DBC files cannot simply be installed independently, their changes have to be merged and kept synchronized between the client, server DBC files, SQL data and AzerothCore itself.

This maintained fork extends that work and adds full **Mag'har Orc support as Race 14**, fixes several inconsistencies in the original merged data, updates the AzerothCore integration and adds optional Playerbots support.

The currently supported custom races are:

- Goblin
- Worgen
- High Elf
- Mag'har Orc (Race 14)

---

# Features

## Mag'har Orc

This fork adds **Mag'har Orc as a fully integrated playable Horde race**.

| Property | Value |
|---|---|
| Race ID | `14` |
| RaceMask | `8192` |
| Racial Skill Line | `792` |
| Faction | Horde |
| Base race behavior | Orc |

Mag'har uses Orc-compatible starting data and receives the appropriate Orc-derived:

- Starting location
- Class initialization
- Weapon skills
- Armor skills
- Language support
- Item eligibility
- Quest eligibility
- Action bar initialization
- Class spell initialization

### Mag'har Racials

Mag'har uses its own racial abilities instead of inheriting the Orc racial spell set:

| Spell ID | Ability |
|---:|---|
| `110001` | Ancestral Call |
| `110002` | Savage Blood |
| `110003` | Sympathetic Vigor |
| `110004` | Unwavering Will |

Race 14 support is synchronized across the relevant client DBC data, server DBC overrides, SQL data, RaceMasks and AzerothCore race definitions.

The default non-ARAC configuration uses the intended Orc-compatible class set for Mag'har rather than exposing every class.

---

## Worgen

Worgen remains a fully playable Alliance race.

This maintained version integrates functionality that previously depended on Lua scripts or was listed as not yet implemented.

### Two Forms

**Two Forms is implemented in the module.**

The intended behavior is:

- Human form can be selected outside combat.
- Entering combat automatically forces Worgen form.
- Worgen form is maintained during combat.
- After combat the player may manually return to human form.
- Male and female Worgen use the appropriate form handling.

Two Forms can be controlled through the module configuration.

### Running Wild

Running Wild handling is integrated into the module rather than requiring the old Lua workaround.

The module handles:

- Male/female Running Wild variants
- Riding skill progression
- Correct spell synchronization

The old Lua implementations are retained only as legacy/reference material where applicable and should not be required for the maintained implementation.

---

## Goblin

Goblin remains a fully playable Horde race with the original Worgoblin functionality integrated into the merged module.

Existing Goblin racial, starting and client-side support is retained while sharing the same synchronized DBC environment as:

- Worgen
- High Elf
- Mag'har Orc

---

## High Elf

High Elf remains a playable Alliance race based on the AzerothCore High Elf implementation by Abracadaniel22.

High Elves:

- Use Blood Elf-based character models
- Use the existing High Elf starting/reputation implementation
- Retain their custom racial implementation
- Are integrated into the same merged DBC set as Goblin, Worgen and Mag'har
- Are supported by the optional Playerbots integration

When ARAC is disabled, High Elves use the intended restricted class matrix rather than all classes.

---

# Client Patches

## patch-A.MPQ

`data/patch-A.MPQ` is the **maintained client patch source** for this fork.

It contains the merged client-side data required by the custom races and should be considered the primary client patch for this module.

The supplied directory is intentionally kept as an unpacked MPQ source directory in Git.

```text
data/
└── patch-A.MPQ/
    └── DBFilesClient/
        ├── AreaTable.dbc
        ├── CharBaseInfo.dbc
        ├── ChrRaces.dbc
        └── ...

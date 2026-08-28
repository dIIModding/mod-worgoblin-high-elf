Purpose

This repository merges and maintains several AzerothCore custom-race and
DBC-dependent modifications in a single compatible module.

The project originally combined the Worgoblin and AzerothCore High Elf
modules together with several other DBC-dependent modifications. Since
modules that modify the same DBC files cannot simply be installed
independently, their changes have to be merged and kept synchronized
between the client, server DBC files, SQL data and AzerothCore itself.

This maintained fork extends that work and adds full Mag'har Orc support
as Race 14, fixes several inconsistencies in the original merged data,
updates the AzerothCore integration and adds optional Playerbots
support.

The currently supported custom races are:

Goblin

Worgen

High Elf

Mag'har Orc (Race 14)

Client patches

patch-A.MPQ

data/patch-A.MPQ is the maintained client patch source for this fork.

It contains the merged client-side data required by the custom races and
should be considered the primary client patch for this module.

The supplied directory is intentionally kept as an unpacked MPQ source
directory in Git. It can either be used as appropriate for your client
setup or packed into patch-A.MPQ.

The corresponding DBC files must also be copied to the AzerothCore
server's Data/dbc directory so that the client and server use matching
race data.

patch-J.MPQ

The original upstream:

data/Optional/patch-J.MPQ

is preserved unchanged.

This fork does not modify or maintain patch-J. All Baercraft-specific
client changes are maintained through patch-A and its optional overlays.

Do not replace patch-A with patch-J.

Mag'har Orc

This fork adds Mag'har Orc as a fully integrated playable Horde race
using:

Race ID: 14

RaceMask: 8192

Racial Skill Line: 792

Mag'har uses Orc-compatible starting data and receives the appropriate
Orc-derived:

starting location

class initialization

weapon skills

armor skills

language support

item eligibility

quest eligibility

action bar initialization

class spell initialization

Mag'har has its own racial abilities instead of inheriting the Orc
racial spell set:

110001 - Ancestral Call

110002 - Savage Blood

110003 - Sympathetic Vigor

110004 - Unwavering Will

Race 14 support has been synchronized across the relevant client DBC
data, server DBC overrides, SQL data, RaceMasks and AzerothCore race
definitions.

The default non-ARAC configuration uses the intended Orc-compatible
class set for Mag'har rather than exposing every class.

Worgen

Worgen remains a fully playable Alliance race.

This maintained version also integrates functionality that previously
depended on Lua scripts or was listed as not yet implemented.

Two Forms

Two Forms support is implemented in the module.

Worgen may use their alternate human form outside combat. When combat
begins, a Worgen in human form is automatically returned to Worgen form.

The intended behavior is:

Human form can be selected outside combat

Entering combat forces Worgen form

Worgen form is maintained during combat

After combat the player may manually return to human form

Male and female Worgen use the appropriate form handling

Two Forms can be controlled through the module configuration.

Running Wild

Running Wild handling is integrated into the module rather than
requiring the old Lua workaround.

The module handles the appropriate male/female Running Wild spells and
riding-skill progression.

The old Lua implementations are retained only as legacy/reference
material where applicable and should not be required for the maintained
implementation.

Goblin

Goblin remains a fully playable Horde race with the original Worgoblin
functionality integrated into the merged module.

Existing Goblin racial, starting and client-side support is retained
while sharing the same synchronized DBC environment as Worgen, High Elf
and Mag'har.

High Elf

High Elf remains a playable Alliance race based on the AzerothCore High
Elf implementation by Abracadaniel22.

High Elves:

use Blood Elf-based character models

use the existing High Elf starting/reputation implementation

retain their custom racial implementation

are integrated into the same merged DBC set as Goblin, Worgen and
Mag'har

are supported by the optional Playerbots integration

When ARAC is disabled, High Elves use the intended restricted class
matrix rather than all classes.

ARAC (All Races All Classes)

ARAC support is optional.

The default configuration is:

Worgoblin.ARAC.Enable = 0

This means the maintained default installation does not enable All Races
All Classes.

Because the race/class selection matrix is also client-side data, ARAC
cannot be enabled or disabled entirely through a server configuration
option.

When ARAC is enabled, the matching optional patch-A CharBaseInfo overlay
must also be used so that the client character creation screen and
server configuration agree.

The original patch-J is not modified for ARAC support.

See CLIENT-PROFILES.md for the exact client-side setup.

Fly Anywhere

Fly Anywhere support is optional and disabled by default.

Default:

Worgoblin.FlyAnywhere.Enable = 0

With Fly Anywhere disabled, normal AzerothCore/WotLK flying restrictions
apply.

When enabled, the module permits flying outside the normally flyable
WotLK areas while retaining the appropriate riding/flying requirements.

The maintained patch-A contains the required fly-capable AreaTable
client data, while the server-side module configuration controls whether
the additional flying behavior is allowed.

This allows the same maintained patch-A installation to be used without
requiring modifications to the original patch-J.

TaxiPath and TaxiPathNodes

The merged client data retains the custom taxi/flight-path work
inherited from the original project, including the Auberdine/Exodar
flight-path modifications where present.

These DBC changes are maintained together with the other custom-race DBC
data so that independent modules do not overwrite one another.

Playerbots

Playerbots support is optional.

This repository contains an integration patch for the Playerbots version
of AzerothCore.

The Playerbots integration has been extended for Mag'har Orc in addition
to the existing Goblin, Worgen and High Elf support.

Mag'har Playerbots are recognized as Horde characters and use
Orc-compatible bot behavior where appropriate, including:

race/faction handling

name generation

starting/travel logic

mount handling

RPG race data

bot creation

The Playerbots integration is kept separate from the base module so that
this repository can also be used on an AzerothCore installation without
Playerbots.

Playerbots requires the Playerbots-compatible AzerothCore core/branch.
Do not apply the Playerbots integration patch to an incompatible
standard AzerothCore tree.

See the included installation documentation before applying the
compatibility patch.

Configuration

The maintained module provides configuration options for the optional
functionality.

Important defaults include:

Worgoblin.ARAC.Enable = 0
Worgoblin.FlyAnywhere.Enable = 0
Worgoblin.Worgen.TwoForms.Enable = 1

The defaults therefore provide:

Custom races enabled

Mag'har enabled

ARAC disabled

Fly Anywhere disabled

Worgen Two Forms enabled

Some features, particularly ARAC, require matching client-side DBC data
in addition to the server configuration.

Important Notes

This module makes extensive use of custom client and server DBC data.

Client and server DBC files must remain synchronized. Mixing DBC files
from unrelated custom-race modules or from another modified WoW client
may cause:

missing races

incorrect race/class combinations

character creation failures

incorrect spells or skills

broken character models

client crashes

A clean WoW 3.3.5a client is therefore strongly recommended as the
starting point.

Do not independently install other versions of Worgoblin, High Elf,
ARAC, Fly Anywhere or other modifications that overwrite the same DBC
files without manually merging their changes first.

How to Install

1) Install the module

Place the repository in your AzerothCore modules directory:

azerothcore-wotlk/
└── modules/
    └── mod-worgoblin-high-elf/

2) Apply the AzerothCore integration patch

This module contains changes required by AzerothCore itself to recognize
the additional custom races, including Mag'har Race 14.

Apply the included AzerothCore integration patch to the compatible
AzerothCore source tree before compiling.

If using Playerbots, also follow the separate Playerbots integration
instructions.

3) Install the server DBC files

Copy the required DBC files from:

data/patch-A.MPQ/DBFilesClient/

to the AzerothCore server DBC directory:

Data/dbc/

The exact server Data directory is controlled by DataDir in
worldserver.conf.

Back up the original DBC directory before replacing files.

Client and server must use matching versions of the modified DBC files.

4) Install patch-A on the WoW client

Use:

data/patch-A.MPQ/

as the maintained client patch source.

The contents must be installed/packed as patch-A.MPQ for the WoW
3.3.5a client as appropriate for your client setup.

Do not substitute the original optional patch-J for the maintained
patch-A.

5) Configure optional features

After installation, review:

mod_worgoblin_high_elf.conf

particularly:

Worgoblin.ARAC.Enable = 0
Worgoblin.FlyAnywhere.Enable = 0
Worgoblin.Worgen.TwoForms.Enable = 1

If ARAC is enabled, also install the corresponding optional patch-A
client overlay described in CLIENT-PROFILES.md.

6) Optional Playerbots support

If using Playerbots, apply the included Playerbots integration patch to
the compatible Playerbots source tree before compiling.

The Playerbots patch includes support for:

Goblin

Worgen

High Elf

Mag'har Orc

A separate fork of this module is not required.

The same module repository is used both with and without Playerbots.

7) Compile AzerothCore

Compile and install AzerothCore normally after applying the required
integration patches.

See the official AzerothCore module installation documentation for
general build instructions.

8) Client signature checks

Custom races require client-side modifications.

The WoW executable must therefore allow the modified client files
required by the custom-race implementation.

Follow the existing WoW 3.3.5a custom-patch/signature-check instructions
appropriate for your client.

Keep a backup of the original executable before applying third-party
client patches.

9) Database installation

The module's SQL files must be installed into the appropriate
AzerothCore databases.

AzerothCore's module SQL updater should normally handle the module SQL
structure when installed correctly.

If SQL files are installed manually, make sure the complete maintained
SQL set is used. Do not combine it with an older Worgoblin/High Elf SQL
installation unless you know which overlapping records must be removed.

The SQL and DBC data supplied by this repository are intended to be used
together.

Compatibility

The maintained release is designed around:

AzerothCore

WoW 3.3.5a

Goblin custom race

Worgen custom race

High Elf custom race

Mag'har Orc custom race

optional ARAC

optional Fly Anywhere

optional Playerbots

Because these features modify overlapping core structures and DBC data,
compatibility with unrelated modules that modify the same files cannot
be guaranteed without manually merging their changes.

Credits

This project builds upon work from several AzerothCore and WoW modding
projects.

Credits include:

heyitsbench and Helias for the Worgoblin modules

idempotentiation for the Worgoblin fork and compatibility work

abracadaniel22 for the AzerothCore High Elf and Fly Anywhere modules

heyitsbench for the original ARAC module

ChromWolf for the updated ARAC module

gitdalisar for the Faction Free module work

the AzerothCore and Playerbots contributors

community members who contributed testing, research and assistance

Baercraft Maintained Fork

This fork consolidates the custom-race implementation and adds the
current Mag'har, Worgen, configuration and Playerbots integration work.

Major changes include:

Full Mag'har Orc Race 14 integration

RaceMask 8192 support throughout the relevant data

Mag'har racial skill line and racial abilities

Corrected Mag'har class/start/skill/spell initialization

Corrected client/server DBC synchronization for Race 14

Worgen Two Forms integration

Worgen combat form handling

Worgen gender-specific handling

Running Wild integration

Optional ARAC configuration

Optional Fly Anywhere configuration

Optional Mag'har-compatible Playerbots integration

Updated AzerothCore custom-race integration patch

SQL and DBC consistency fixes

Removal of obsolete generated patch-J variants

Original upstream patch-J preserved unchanged

For installation details and client profile information, also read:

FINAL-INSTALL.md

CLIENT-PROFILES.md

MAGHAR-FIX.md

RELEASE-NOTES-BAERCRAFT.md

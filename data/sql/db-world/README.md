# Database installation

The merged module now provides two single-file installers for the AzerothCore **world** database.

## Required

Import `install.sql` into your world database (normally `acore_world`). It contains the complete maintained `dbc/` and `base/` SQL set in a deterministic order.

Example from the MySQL/MariaDB command line:

```sql
USE acore_world;
SOURCE C:/path/to/mod-worgoblin-high-elf/data/sql/db-world/install.sql;
```

Or from a shell:

```bash
mysql -u root -p acore_world < data/sql/db-world/install.sql
```

## Optional extras

`install-extras.sql` is **not required** for the custom races. It contains the files under `extra/`:

- class trainers
- mount vendors
- DK quest additions
- Cataclysm-style starting gear

Install it only if you want those extras:

```bash
mysql -u root -p acore_world < data/sql/db-world/install-extras.sql
```

Do not import the individual files again after using the combined installer unless you intentionally want to reapply their changes.

## Re-running the installer

`install.sql` is designed to be safe to run again after a partial or completed installation. In particular, the `playercreateinfo_skills` RaceMask migrations use `INSERT IGNORE` plus targeted cleanup instead of updating primary-key RaceMask values in place. This avoids duplicate-key failures such as `Duplicate entry ... for key playercreateinfo_skills.PRIMARY`.

## Upgrading from v5.2 after error 1062

If v5.2 stopped with a duplicate key in `playercreateinfo_skills`, use the v5.3 `install.sql` and run it again from the beginning. The RaceMask migration is now collision-safe. A standalone `repair-playercreateinfo-skills.sql` is also included for diagnostics/recovery, but the full `install.sql` is recommended so any statements after the original failure are also applied.

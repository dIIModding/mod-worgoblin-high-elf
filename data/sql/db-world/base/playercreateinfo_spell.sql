-- Mandatory Maghar racial spells.
-- These use playercreateinfo_spell so they do not depend on PlayerStart.CustomSpells.
DELETE FROM `playercreateinfo_spell`
WHERE `racemask` = 8192 AND `Spell` IN (110001,110002,110003,110004);

INSERT INTO `playercreateinfo_spell` (`racemask`,`classmask`,`Spell`,`Note`) VALUES
(8192,365,110001,'Maghar - Ancestral Call'),
(8192,365,110002,'Maghar - Savage Blood'),
(8192,365,110003,'Maghar - Sympathetic Vigor'),
(8192,365,110004,'Maghar - Unwavering Will');

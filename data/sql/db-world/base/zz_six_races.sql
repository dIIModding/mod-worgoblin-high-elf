-- Baercraft six-race expansion (Race IDs 25-30).
-- IDs 15-24 are intentionally preserved because ChrRaces.dbc already uses them for NPC races.
SET @old_sql_mode := @@sql_mode;

-- Starting locations/classes: clone the proven base-race rows, including ARAC rows.
DELETE FROM `playercreateinfo` WHERE `race` IN (25,26,27,28,29,30);
INSERT INTO `playercreateinfo` (`race`,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation`)
SELECT 25,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `playercreateinfo` WHERE `race`=6;
INSERT INTO `playercreateinfo` SELECT 26,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `playercreateinfo` WHERE `race`=11;
INSERT INTO `playercreateinfo` SELECT 27,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `playercreateinfo` WHERE `race`=8;
INSERT INTO `playercreateinfo` SELECT 28,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `playercreateinfo` WHERE `race`=3;
INSERT INTO `playercreateinfo` SELECT 29,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `playercreateinfo` WHERE `race`=8;
INSERT INTO `playercreateinfo` SELECT 30,`class`,`map`,`zone`,`position_x`,`position_y`,`position_z`,`orientation` FROM `playercreateinfo` WHERE `race`=3;

-- Starting stats.
DELETE FROM `player_race_stats` WHERE `Race` IN (25,26,27,28,29,30);
INSERT INTO `player_race_stats` SELECT 25,`Strength`,`Agility`,`Stamina`,`Intellect`,`Spirit` FROM `player_race_stats` WHERE `Race`=6;
INSERT INTO `player_race_stats` SELECT 26,`Strength`,`Agility`,`Stamina`,`Intellect`,`Spirit` FROM `player_race_stats` WHERE `Race`=11;
INSERT INTO `player_race_stats` SELECT 27,`Strength`,`Agility`,`Stamina`,`Intellect`,`Spirit` FROM `player_race_stats` WHERE `Race`=8;
INSERT INTO `player_race_stats` SELECT 28,`Strength`,`Agility`,`Stamina`,`Intellect`,`Spirit` FROM `player_race_stats` WHERE `Race`=3;
INSERT INTO `player_race_stats` SELECT 29,`Strength`,`Agility`,`Stamina`,`Intellect`,`Spirit` FROM `player_race_stats` WHERE `Race`=8;
INSERT INTO `player_race_stats` SELECT 30,`Strength`,`Agility`,`Stamina`,`Intellect`,`Spirit` FROM `player_race_stats` WHERE `Race`=3;

-- Action bars inherit from the base race. This includes the base racial action buttons.
DELETE FROM `playercreateinfo_action` WHERE `race` IN (25,26,27,28,29,30);
INSERT IGNORE INTO `playercreateinfo_action` SELECT 25,`class`,`button`,`action`,`type` FROM `playercreateinfo_action` WHERE `race`=6;
INSERT IGNORE INTO `playercreateinfo_action` SELECT 26,`class`,`button`,`action`,`type` FROM `playercreateinfo_action` WHERE `race`=11;
INSERT IGNORE INTO `playercreateinfo_action` SELECT 27,`class`,`button`,`action`,`type` FROM `playercreateinfo_action` WHERE `race`=8;
INSERT IGNORE INTO `playercreateinfo_action` SELECT 28,`class`,`button`,`action`,`type` FROM `playercreateinfo_action` WHERE `race`=3;
INSERT IGNORE INTO `playercreateinfo_action` SELECT 29,`class`,`button`,`action`,`type` FROM `playercreateinfo_action` WHERE `race`=8;
INSERT IGNORE INTO `playercreateinfo_action` SELECT 30,`class`,`button`,`action`,`type` FROM `playercreateinfo_action` WHERE `race`=3;

-- Extend item/quest race masks from each base race to its derivatives.
UPDATE `item_template` SET `AllowableRace` = `AllowableRace` | 16777216 WHERE (`AllowableRace` & 32) <> 0;
UPDATE `item_template` SET `AllowableRace` = `AllowableRace` | 33554432 WHERE (`AllowableRace` & 1024) <> 0;
UPDATE `item_template` SET `AllowableRace` = `AllowableRace` | 67108864 | 268435456 WHERE (`AllowableRace` & 128) <> 0;
UPDATE `item_template` SET `AllowableRace` = `AllowableRace` | 134217728 | 536870912 WHERE (`AllowableRace` & 4) <> 0;
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 16777216 WHERE (`AllowableRaces` & 32) <> 0;
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 33554432 WHERE (`AllowableRaces` & 1024) <> 0;
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 67108864 | 268435456 WHERE (`AllowableRaces` & 128) <> 0;
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 134217728 | 536870912 WHERE (`AllowableRaces` & 4) <> 0;

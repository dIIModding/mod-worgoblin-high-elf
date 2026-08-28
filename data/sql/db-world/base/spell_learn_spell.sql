-- Running Wild is synchronized by src/Worgoblin.cpp because the correct
-- spell is gender- and riding-rank-dependent. Remove legacy data-driven
-- links that could teach the wrong gender variant or recurse while learning.
DELETE FROM `spell_learn_spell`
WHERE `entry` IN (87840, 87841, 110010, 110011)
   OR `SpellID` IN (87840, 87841, 110010, 110011);

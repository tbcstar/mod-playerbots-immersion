-- Applied automatically by the worldserver database updater through the module SQL directory
-- (modules/mod-playerbots-immersion/data/sql/db-world). Re-running this file is safe.

-- PvP Life 玩家可见喊话文案的中文化（WORLD）。
-- 只改 pvp_life_chat.text，不改 id、activity_type、channel、speaker_team、weight、enabled，
-- 因此可安全重复执行：每行以英文原文作守卫，第一次执行后中文已就位，再次执行不会再匹配任何行。
-- 顺序：先应用 world_pvp_life.sql（建表 + 写入英文种子），再应用本文件。
-- 例：SOURCE data/sql/modules/mod-playerbots-immersion/world_pvp_life_chat_zhcn.sql;
--
-- 说明：为什么不直接改英文种子？模块会跟随上游更新（合并会覆盖种子文件），
-- 独立的中文化文件在合并时不会冲突，也不会把已发布的行冲回英文。

-- ---------------------------------------------------------------- ForTheHorde：部落攻打暴风城，联盟守军喊话
UPDATE `pvp_life_chat` SET `text` = '部落打进暴风城了！' WHERE `activity_type` = 2 AND `channel` = 0 AND `speaker_team` = 0 AND `text` = 'Horde in Stormwind!';
UPDATE `pvp_life_chat` SET `text` = '部落在城门口！' WHERE `activity_type` = 2 AND `channel` = 0 AND `speaker_team` = 0 AND `text` = 'Horde at the gates!';
UPDATE `pvp_life_chat` SET `text` = '保卫暴风城！' WHERE `activity_type` = 2 AND `channel` = 0 AND `speaker_team` = 0 AND `text` = 'Defend Stormwind!';
UPDATE `pvp_life_chat` SET `text` = '部落入侵暴风城！' WHERE `activity_type` = 2 AND `channel` = 0 AND `speaker_team` = 0 AND `text` = 'Horde in SW!';
UPDATE `pvp_life_chat` SET `text` = '部落进暴风城了' WHERE `activity_type` = 2 AND `channel` = 1 AND `speaker_team` = 0 AND `text` = 'horde in sw';
UPDATE `pvp_life_chat` SET `text` = '部落在暴风城门口' WHERE `activity_type` = 2 AND `channel` = 1 AND `speaker_team` = 0 AND `text` = 'horde at sw gates';
UPDATE `pvp_life_chat` SET `text` = '暴风城求支援' WHERE `activity_type` = 2 AND `channel` = 1 AND `speaker_team` = 0 AND `text` = 'need help sw';
UPDATE `pvp_life_chat` SET `text` = '部落打暴风城，来防守' WHERE `activity_type` = 2 AND `channel` = 1 AND `speaker_team` = 0 AND `text` = 'horde raid sw go def';
UPDATE `pvp_life_chat` SET `text` = '部落在暴风城' WHERE `activity_type` = 2 AND `channel` = 1 AND `speaker_team` = 0 AND `text` = 'horde in stormwind';

-- ---------------------------------------------------------------- ForTheAlliance：联盟攻打奥格瑞玛，部落守军喊话
UPDATE `pvp_life_chat` SET `text` = '联盟打进奥格瑞玛了！' WHERE `activity_type` = 3 AND `channel` = 0 AND `speaker_team` = 1 AND `text` = 'Alliance in Orgrimmar!';
UPDATE `pvp_life_chat` SET `text` = '联盟在城门口！' WHERE `activity_type` = 3 AND `channel` = 0 AND `speaker_team` = 1 AND `text` = 'Alliance at the gates!';
UPDATE `pvp_life_chat` SET `text` = '保卫奥格瑞玛！' WHERE `activity_type` = 3 AND `channel` = 0 AND `speaker_team` = 1 AND `text` = 'Defend Orgrimmar!';
UPDATE `pvp_life_chat` SET `text` = '联盟入侵奥格瑞玛！' WHERE `activity_type` = 3 AND `channel` = 0 AND `speaker_team` = 1 AND `text` = 'Alliance in Org!';
UPDATE `pvp_life_chat` SET `text` = '联盟进奥格了' WHERE `activity_type` = 3 AND `channel` = 1 AND `speaker_team` = 1 AND `text` = 'ally in org';
UPDATE `pvp_life_chat` SET `text` = '联盟在奥格瑞玛' WHERE `activity_type` = 3 AND `channel` = 1 AND `speaker_team` = 1 AND `text` = 'alliance in org';
UPDATE `pvp_life_chat` SET `text` = '奥格求支援' WHERE `activity_type` = 3 AND `channel` = 1 AND `speaker_team` = 1 AND `text` = 'need help org';
UPDATE `pvp_life_chat` SET `text` = '联盟打奥格，来防守' WHERE `activity_type` = 3 AND `channel` = 1 AND `speaker_team` = 1 AND `text` = 'ally raid org go def';
UPDATE `pvp_life_chat` SET `text` = '联盟在奥格门口' WHERE `activity_type` = 3 AND `channel` = 1 AND `speaker_team` = 1 AND `text` = 'alliance at org gates';

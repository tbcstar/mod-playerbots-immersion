-- Applied automatically by the worldserver database updater through the module SQL directory
-- (modules/mod-playerbots-immersion/data/sql/db-world). Re-running this file is safe.

-- City Life / PvP Life 玩家可见聊天文案的中文化（WORLD）。
-- 只改 city_life_custom_chat.text，不改 id、权重、频道、阵营、开关，因此可安全重复执行：
-- 每行以英文原文作守卫，第一次执行后中文已就位，再次执行不会再匹配任何行。
-- 顺序：先应用 world_city_life_custom.sql（建表 + 写入英文种子），再应用本文件。
-- 例：SOURCE data/sql/modules/mod-playerbots-immersion/world_city_life_custom_zhcn.sql;
--
-- 说明：为什么不直接改英文种子？模块会跟随上游更新（合并会覆盖种子文件），
-- 独立的中文化文件在合并时不会冲突，也不会把已发布的行冲回英文。

-- ---------------------------------------------------------------- 乞丐（beggar）
UPDATE `city_life_custom_chat` SET `text` = '给点金币吧 :(' WHERE `id` = 1001 AND `text` = 'pls gold :(';
UPDATE `city_life_custom_chat` SET `text` = '赏点金币给刚出道的冒险者吧？' WHERE `id` = 1002 AND `text` = 'Spare a little gold for a fresh adventurer?';
UPDATE `city_life_custom_chat` SET `text` = '交易我 10 金，我给你跳支专属舞蹈！' WHERE `id` = 1003 AND `text` = '10g trade and I will give you a private dance!';
UPDATE `city_life_custom_chat` SET `text` = '在攒钱买第一匹坐骑，每一铜板都算数！' WHERE `id` = 1004 AND `text` = 'Saving for my first mount. Every copper helps!';
UPDATE `city_life_custom_chat` SET `text` = '我在拍卖行把家底赔光了，字面意思。' WHERE `id` = 1005 AND `text` = 'Lost my shirt at the auction house. Literally.';
UPDATE `city_life_custom_chat` SET `text` = '谁有多余的背包？我的基本只剩空气。' WHERE `id` = 1006 AND `text` = 'Does anyone have a spare bag? Mine is mostly air.';

-- ---------------------------------------------------------------- 收购者（buyer）
UPDATE `city_life_custom_chat` SET `text` = '收 55-60 级绿装，每件 10 金！' WHERE `id` = 2001 AND `text` = 'WTB level 55-60 green gear, 10g each!';
UPDATE `city_life_custom_chat` SET `text` = '10 金收 55-60 级绿装，翻翻你们的背包！' WHERE `id` = 2002 AND `text` = 'Buying level 55-60 greens for 10 gold. Check your bags!';
UPDATE `city_life_custom_chat` SET `text` = '有多余的满级绿装吗？每件 10 金收！' WHERE `id` = 2003 AND `text` = 'Got spare endgame greens? Offering 10g each!';
UPDATE `city_life_custom_chat` SET `text` = '收 55-60 级绿装，每件 10 金！' WHERE `id` = 2004 AND `text` = 'WTB green level 55-60 gear. 10g per item!';

-- ---------------------------------------------------------------- 钓鱼（fishing）
UPDATE `city_life_custom_chat` SET `text` = '还是没钓到乌龟……' WHERE `id` = 3001 AND `text` = 'Still no turtle...';
UPDATE `city_life_custom_chat` SET `text` = '再抛一竿就好。' WHERE `id` = 3002 AND `text` = 'Just one more cast.';
UPDATE `city_life_custom_chat` SET `text` = '今天鱼赢麻了。' WHERE `id` = 3003 AND `text` = 'The fish are winning today.';
UPDATE `city_life_custom_chat` SET `text` = '还有谁也全是钓上垃圾？' WHERE `id` = 3004 AND `text` = 'Anyone else catching nothing but junk?';
UPDATE `city_life_custom_chat` SET `text` = '安静的角落，一根鱼竿，完美。' WHERE `id` = 3005 AND `text` = 'A quiet spot and a fishing pole. Perfect.';

-- ---------------------------------------------------------------- 闲聊（conversation，一问一答一谢）
UPDATE `city_life_custom_chat` SET `text` = '骑术训练师在哪？' WHERE `id` = 10010 AND `text` = 'Where is the riding trainer?';
UPDATE `city_life_custom_chat` SET `text` = '问卫兵，他们能在地图上标出训练师。' WHERE `id` = 10011 AND `text` = 'Ask a guard; they can mark the trainer on your map.';
UPDATE `city_life_custom_chat` SET `text` = '谢了！我的脚会很感激。' WHERE `id` = 10012 AND `text` = 'Thanks! My feet will appreciate it.';
UPDATE `city_life_custom_chat` SET `text` = '你看过拍卖行的价格了吗？' WHERE `id` = 10020 AND `text` = 'Have you seen the prices at the auction house?';
UPDATE `city_life_custom_chat` SET `text` = '看过一次，我的钱包到现在还没缓过来。' WHERE `id` = 10021 AND `text` = 'I looked once. My wallet is still recovering.';
UPDATE `city_life_custom_chat` SET `text` = '看来还是我自己去刷吧。' WHERE `id` = 10022 AND `text` = 'Maybe I will farm it myself after all.';
UPDATE `city_life_custom_chat` SET `text` = '今天鱼钓得怎么样？' WHERE `id` = 10030 AND `text` = 'How is the fishing today?';
UPDATE `city_life_custom_chat` SET `text` = '主要是耐心，外加偶尔几条鱼。' WHERE `id` = 10031 AND `text` = 'Mostly patience, with a little fish on the side.';
UPDATE `city_life_custom_chat` SET `text` = '说得也是，好运！' WHERE `id` = 10032 AND `text` = 'Sounds about right. Good luck!';
UPDATE `city_life_custom_chat` SET `text` = '你那坐骑真帅！' WHERE `id` = 10040 AND `text` = 'That mount looks amazing!';
UPDATE `city_life_custom_chat` SET `text` = '谢谢！可花了不少时间才弄到。' WHERE `id` = 10041 AND `text` = 'Thanks! It took quite a while to get.';
UPDATE `city_life_custom_chat` SET `text` = '值了，一路顺风！' WHERE `id` = 10042 AND `text` = 'Worth it. Safe travels!';
UPDATE `city_life_custom_chat` SET `text` = '知道哪里修装备好吗？' WHERE `id` = 10050 AND `text` = 'Do you know a good place to repair?';
UPDATE `city_life_custom_chat` SET `text` = '附近的装备商应该能帮上忙。' WHERE `id` = 10051 AND `text` = 'One of the nearby equipment vendors should help.';
UPDATE `city_life_custom_chat` SET `text` = '谢啦，我这身装备可真该修了。' WHERE `id` = 10052 AND `text` = 'Cheers, my armor has seen better days.';
UPDATE `city_life_custom_chat` SET `text` = '准备好再去冒险一趟了吗？' WHERE `id` = 10060 AND `text` = 'Ready for another adventure?';
UPDATE `city_life_custom_chat` SET `text` = '等我先给背包腾点地方。' WHERE `id` = 10061 AND `text` = 'After I clear some space in these bags.';
UPDATE `city_life_custom_chat` SET `text` = '我也一样，银行见！' WHERE `id` = 10062 AND `text` = 'Same problem here. See you at the bank!';

-- ---------------------------------------------------------------- 传奇居民（legendary）
UPDATE `city_life_custom_chat` SET `text` = '那边的小子，最近见过像样的对手吗？' WHERE `id` = 11001 AND `text` = 'You there. Have you seen a worthy opponent lately?';
UPDATE `city_life_custom_chat` SET `text` = '这身盔甲经历的战争，比你活过的年数还多。' WHERE `id` = 11002 AND `text` = 'This armor has seen more battles than you have years.';
UPDATE `city_life_custom_chat` SET `text` = '今天拍卖行挺热闹，挺好，让他们为几铜板争去吧。' WHERE `id` = 11003 AND `text` = 'The auction house is busy today. Good. Let them fight over copper.';
UPDATE `city_life_custom_chat` SET `text` = '我记得这城市还只是几顶帐篷的时候。' WHERE `id` = 11004 AND `text` = 'I remember when this city was still a handful of tents.';
UPDATE `city_life_custom_chat` SET `text` = '英雄的本事，全看撑着这座城的人。' WHERE `id` = 11005 AND `text` = 'A hero is only as good as the people who keep the city standing.';
UPDATE `city_life_custom_chat` SET `text` = '你要找麻烦，那就找对地方了。' WHERE `id` = 11006 AND `text` = 'If you are looking for trouble, you are looking in the right place.';
UPDATE `city_life_custom_chat` SET `text` = '我的公会见过比这惨烈得多的战争，惨烈得多。' WHERE `id` = 11007 AND `text` = 'My guild has seen worse wars than this. Much worse.';
UPDATE `city_life_custom_chat` SET `text` = '在广场上看着能学到不少东西，大多不太体面。' WHERE `id` = 11008 AND `text` = 'You can learn a lot by watching the square. Most of it is not flattering.';
UPDATE `city_life_custom_chat` SET `text` = '刀要快、钱袋要满、脑子要清——顺序别弄反。' WHERE `id` = 11009 AND `text` = 'Sharp blade, full purse, clear head. In that order.';
UPDATE `city_life_custom_chat` SET `text` = '年轻人冲进去，老家伙们还能走出来。' WHERE `id` = 11010 AND `text` = 'The young ones rush in. The old ones walk out again.';
UPDATE `city_life_custom_chat` SET `text` = '能歇就歇会儿，北边的路很长。' WHERE `id` = 11011 AND `text` = 'Rest while you can. The road north is long.';
UPDATE `city_life_custom_chat` SET `text` = '这些伤疤是我挣来的，我打算一直留着。' WHERE `id` = 11012 AND `text` = 'I have earned these scars. I intend to keep them.';

-- ---------------------------------------------------------------- Feles Noctis（legendary_feles）
UPDATE `city_life_custom_chat` SET `text` = '这服上的每个模块我都测过。报酬是一袋 bug 报告和两条绷带。' WHERE `id` = 11101 AND `text` = 'I have tested every module on this realm. My reward is a bag of bug reports and two bandages.';
UPDATE `city_life_custom_chat` SET `text` = '他们说“来 AFK Realm 玩吧，很轻松的”。从第一个补丁起我就没轻松过。' WHERE `id` = 11102 AND `text` = 'They said "play AFK Realm, it is relaxing". I have not relaxed since the first patch.';
UPDATE `city_life_custom_chat` SET `text` = '每天早上一个新更新，每天晚上一个新 bug，每夜一份新报告。' WHERE `id` = 11103 AND `text` = 'Every morning brings a new update. Every evening brings a new bug. Every night brings another bug report.';
UPDATE `city_life_custom_chat` SET `text` = '我在拍卖模块报了个 bug，现在拍卖行反过来给我开调查费账单。' WHERE `id` = 11104 AND `text` = 'I reported a bug in the auction module. Now the auction house sends me invoices for the investigation.';
UPDATE `city_life_custom_chat` SET `text` = '补丁说明写着“小幅修复”，我整个角色面板都不同意。' WHERE `id` = 11105 AND `text` = 'The patch notes said "minor fixes". My entire character sheet disagrees.';
UPDATE `city_life_custom_chat` SET `text` = '我用 /bug 用得太勤，这命令现在都会跟我打招呼了。' WHERE `id` = 11106 AND `text` = 'I have used /bug so often that the command now greets me by name.';
UPDATE `city_life_custom_chat` SET `text` = 'AFK Realm：少玩多报，要多报，最好赶在早饭之前。' WHERE `id` = 11107 AND `text` = 'AFK Realm: play less, report more. Much more. Preferably before breakfast.';
UPDATE `city_life_custom_chat` SET `text` = '他们给我封了“传奇测试员”，报酬是曝光率和免费头疼。' WHERE `id` = 11108 AND `text` = 'They gave me the title "Legendary Beta Tester". The pay is exposure and a free headache.';
UPDATE `city_life_custom_chat` SET `text` = '我以前是去冒险的，现在只刷新更新日志，等着回滚。' WHERE `id` = 11109 AND `text` = 'I used to go on adventures. Now I refresh the changelog and wait for the rollback.';
UPDATE `city_life_custom_chat` SET `text` = '看见 bug 就报吧，我需要点陪伴。' WHERE `id` = 11110 AND `text` = 'If you see a bug, report it. I need the company.';
UPDATE `city_life_custom_chat` SET `text` = '我包里全是草药、绷带和没结的单子。' WHERE `id` = 11111 AND `text` = 'My bags are full of herbs, bandages and unresolved tickets.';
UPDATE `city_life_custom_chat` SET `text` = '更新弄坏了我最喜欢的“功能”，他们把它从更新日志里删掉就算修好了。' WHERE `id` = 11112 AND `text` = 'The update broke my favorite feature. They fixed it by removing it from the patch notes.';
UPDATE `city_life_custom_chat` SET `text` = '我不是 AFK，我是在等下一个热修。' WHERE `id` = 11113 AND `text` = 'I am not AFK. I am waiting for the next hotfix.';
UPDATE `city_life_custom_chat` SET `text` = '服务器很稳——我们对玩家这么说，有时也这么对开发说。' WHERE `id` = 11114 AND `text` = 'The realm is stable. That is what we tell the players, and sometimes the developers.';
UPDATE `city_life_custom_chat` SET `text` = '我见过代码，也见过光——那光是回滚。' WHERE `id` = 11115 AND `text` = 'I have seen the code. I have also seen the light. The light was a rollback.';

-- ---------------------------------------------------------------- Simple GeekAce（legendary_simplegeekace）
UPDATE `city_life_custom_chat` SET `text` = '我是圣骑士，我的神圣职责就是测别人的补丁。' WHERE `id` = 11201 AND `text` = 'I am a Paladin. My sacred duty is testing other people''s patches.';
UPDATE `city_life_custom_chat` SET `text` = '圣光指引我，可惜总把我引向下一个 bug 报告。' WHERE `id` = 11202 AND `text` = 'The Light guides me. Unfortunately, it guides me straight into another bug report.';
UPDATE `city_life_custom_chat` SET `text` = '每日更新？更像每日惊喜，配更差的掉落。' WHERE `id` = 11203 AND `text` = 'Daily updates? More like daily surprises with worse loot.';
UPDATE `city_life_custom_chat` SET `text` = '我奶过团本，但 AFK Realm 的工单系统才是真正的考验。' WHERE `id` = 11204 AND `text` = 'I have healed through raids. Nothing prepared me for the AFK Realm issue tracker.';
UPDATE `city_life_custom_chat` SET `text` = '我的测试员徽章是全服唯一永远不会被砍的装备。' WHERE `id` = 11205 AND `text` = 'My beta tester badge is the only item on this realm that never gets nerfed.';
UPDATE `city_life_custom_chat` SET `text` = '他们说“测一下新模块”，我问是哪一个，他们说“对”。' WHERE `id` = 11206 AND `text` = 'They said "test the new module". I asked which one. They said "yes".';
UPDATE `city_life_custom_chat` SET `text` = '我读过的更新日志比战斗日志还多。' WHERE `id` = 11207 AND `text` = 'I have read more changelogs than combat logs.';
UPDATE `city_life_custom_chat` SET `text` = '服务器没事。服务器没事。服务器没事。' WHERE `id` = 11208 AND `text` = 'The server is fine. The server is fine. The server is fine.';
UPDATE `city_life_custom_chat` SET `text` = '我报了个崩溃，他们顺手又发了个新的。' WHERE `id` = 11209 AND `text` = 'I reported a crash. They shipped a new one with it.';
UPDATE `city_life_custom_chat` SET `text` = '每次更新：前进两步、后退一步，再横着三步撞墙。' WHERE `id` = 11210 AND `text` = 'Every update: two steps forward, one step back, three steps sideways into a wall.';
UPDATE `city_life_custom_chat` SET `text` = '我有神圣之盾，但它挡不住补丁说明。' WHERE `id` = 11211 AND `text` = 'I have a holy shield. It does not protect against patch notes.';
UPDATE `city_life_custom_chat` SET `text` = '我的 DPS 很低，但我的 bug 报告是史诗品质。' WHERE `id` = 11212 AND `text` = 'My DPS is low, but my bug reports are mythic quality.';
UPDATE `city_life_custom_chat` SET `text` = 'AFK Realm 是种生活方式，主要是“等修复”那部分。' WHERE `id` = 11213 AND `text` = 'AFK Realm is a lifestyle. Mostly the "waiting for a fix" part.';
UPDATE `city_life_custom_chat` SET `text` = '以前是为了好玩而玩，现在是为了回归测试而玩。' WHERE `id` = 11214 AND `text` = 'I used to play for fun. Now I play for regression testing.';
UPDATE `city_life_custom_chat` SET `text` = '好消息：bug 修好了。坏消息：换了个更大的。' WHERE `id` = 11215 AND `text` = 'The good news: the bug is fixed. The bad news: it was replaced by a bigger one.';
UPDATE `city_life_custom_chat` SET `text` = '他们叫它热修，我叫它没人要的新功能。' WHERE `id` = 11216 AND `text` = 'They call it a hotfix. I call it a new feature nobody asked for.';
UPDATE `city_life_custom_chat` SET `text` = '我的测试员合同写着“偶尔测试”，这词弹性真大。' WHERE `id` = 11217 AND `text` = 'My beta tester contract says "occasional testing". It is a very flexible word.';
UPDATE `city_life_custom_chat` SET `text` = '我见过未来：它有一条更新日志，没有任何解释。' WHERE `id` = 11218 AND `text` = 'I have seen the future. It has a changelog entry and no explanation.';
UPDATE `city_life_custom_chat` SET `text` = '每个模块都完美运行——在我机器上、在梦里、在上次更新之前。' WHERE `id` = 11219 AND `text` = 'Every module works perfectly. On my machine. In a dream. Before the last update.';
UPDATE `city_life_custom_chat` SET `text` = '我公会银行有个标签，塞满证明昨天还能用的截图。' WHERE `id` = 11220 AND `text` = 'I have a guild bank tab full of screenshots proving it worked yesterday.';

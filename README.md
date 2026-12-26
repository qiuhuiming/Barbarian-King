# Barbarian King (v 1)

Eight kings rise from the barbarian camps, found cities and lead their tribes to war. Beat one, and he fights for you.

An add-on for Super Power. It needs `(1) CIV5MPDLL` v72 or newer and `(2) Super Power` v11 or newer. Enable it to switch everything below on.

Every rule with its number, default and reason is in [SPEC.md](SPEC.md).

**Which CIV5MPDLL:** CIV5MPDLL v72, build `d1043ccf` or newer. The first v72 (build `20e7a40d`, "v72rel") is too old, although it has the same version number: it lacks [pull request 94](https://github.com/YANYVDU/CIV5MPDLL/pull/94). The game shows no error message with it, but it skips most of this mod's settings, and kings become much stronger than described here. Use the newest Super Power v11 as well: V11.1 or later.

The CIV5MPDLL build must include the promotion rework and its updated database schema. The DLL supplies the rules, and this mod sets the abilities, costs and rewards in SQL. It requires the tables UnitPromotions_KillRewards and BarbarianCity_PlunderBuildings, the promotion field KeepBaseCombatOnUpgrade, the HandicapInfos fields BarbarianTribeMaxUnitsChange and BarbarianTribeCityAttackChange, the Worlds field BarbarianKingCityDistance, and the Defines BARBARIAN_TRIBE_CITY_ATTACK_SHIP_PERCENT, BARBARIAN_TRIBE_CITY_ATTACK_HUMAN_LEVEL, BARBARIAN_TRIBE_BURNED_CITY_UNITS, BARBARIAN_TRIBE_PILLAGE_TRAINING_PERCENT and BARBARIAN_TRIBE_RAGING_PILLAGE_TRAINING_PERCENT.

## At a glance

- **More barbarians.** There are more camps, they return faster, and each one sends out troops about twice as often. Computer players no longer have a bonus against barbarians (+60% in Super Power). Human players keep theirs on the two lowest levels.
- **Raging Barbarians.** With this game option camps start earlier and send out units faster, and kings build empires instead of burning cities. See [Raging Barbarians](#raging-barbarians). The option no longer gives units +25% against barbarians.
- **Barbarian Kings.** From turn 5 on at Standard speed, a camp can turn into a city ruled by a king, if he can reach a civilization or a city-state from there and the camp is at least 6 tiles away from every city of a civilization, human or computer. City-states do not count, and if somebody settles closer to him later, nothing happens. You can change this distance for each map size, see [Distance of new kings](#distance-of-new-kings). Every camp tries on its own, so several kings rise early. Test games on Standard maps with city-states had on average 2 kings by turn 10, 4 by turn 20, 6 by turn 30 and between 7 and 8 by turn 40. Smaller maps have fewer. The first turn and the chance follow the game speed like the cost of buildings.
- **Tribes.** The troops trained in a king's city are his tribe and follow him alone. The city starts with Walls, Barracks and an Armory. It trains only military units, twice as fast as normal (+100%), and faster still in every later era (+100% each), because units cost more and more. At 20 troops, not counting the king, it orders no new units. In a normal game every other city that the tribe holds can still bring it one unit above that. Barbarians from camps live as before.
- **A race for his cities.** Computer players plan sieges of the cities that kings hold, as they do in a war against a civilization, and value a king's own city most. They only go over land, need spare troops, only know the cities that they have found, keep guards at home, and put a war that goes badly first.
- **Difficulty.** Kings keep up with the computer players: their cities get the same discount on units. Their land units are stronger against cities on every higher level, but against yours no more than on Prince, and tribes are larger from Emperor on. See [Difficulty](#difficulty).
- **Invasions.** The king leads his tribe against the cities of civilizations, human or AI, and of city-states, and burns them down one after the other. With Raging Barbarians he keeps them.
- **Win him over.** Defeat the king or take his city, and both are yours.
  - He joins you with half his HP and can act from the next turn on.
  - He keeps his strength, Movement, experience, level and promotions, and at sea his way into the ocean.
  - Upgrades cost as much as for an ordinary unit. They never lower his base Combat Strength or Movement, and he keeps his name.
  - He is never disbanded for lack of gold.
  - His tribe falls apart, and its units become ordinary barbarians.
  - Other cities that his tribe holds, such as an original capital, stay barbarian. With Raging Barbarians you get them all.
  - Only a civilization can win him. If a city-state kills him, he is gone, and his city fights on without him.

## The kings

Each king appears at most once per game, the two with ships only by the sea. As long as he is wild, he keeps growing:

- **Strength and Movement.** He becomes as strong and as fast as the best units of his kind that the barbarians know. Fritigern and Arminius go on as tanks.
- **The ocean.** Rollo and Genseric can enter it once the barbarians have Frigates.
- **Experience.** He gains it in every fight, gains levels and chooses promotions, at the same speed on every difficulty level. He never chooses one that heals him. His troops and other barbarians gain none.

All of them have two promotions in common:

- *Barbarian King*: +50% Combat Strength and +50 HP. He never loses base Combat Strength or Movement when upgraded and is never disbanded for lack of gold. Rollo and Genseric have *Barbarian King (Naval)* instead: the same with +25% Combat Strength, because their ships are much stronger than the other kings from the start.
- *Quick Study*, from Super Power: doubles the experience he gains, also while he is wild.

| King | Fights as | Ability |
|---|---|---|
| Vercingetorix of the Gauls | Swordsman | *Defiance of Alesia*: adds 10% of the base Combat Strength of every visible enemy unit within 2 tiles to his own. |
| Fritigern of the Visigoths | Horseman | *Riders of Adrianople*: +1 Movement and 1 extra attack per turn. Can move after attacking, and attacking cities does not cost him all his Movement. Pillaging is free. Pillaging an improvement grants +100% Gold and heals 20 extra HP. |
| Theodoric the Great of the Ostrogoths | Swordsman | *Heir of Rome*: learns a permanent tactic from each kind of unit he defeats, in attack or defense. See the table below. |
| Arminius of the Cherusci | Horseman | *Ambush at Teutoburg*: invisible in forests and jungles, can spot invisible units, and ignores the movement cost of both. Hills and rivers still cost extra. His first attack each turn deals 25 extra damage if he attacks from either. |
| Rollo of the Vikings | Trireme | *Raiders of the Seine*: +50 HP. When he pillages an improvement or attacks a city, he also pillages up to 2 random improvements of that city. Each one grants Gold and heals 25 HP. |
| Alfred the Great of the Saxons | Swordsman | *Burhs of Wessex*: ranged attacks at 1 tile, with Ranged Strength equal to his Combat Strength. Builds a burh every 5 turns. See below. |
| Genseric of the Vandals | Trireme | *Sack of Rome*: +50 HP. A city he damages is besieged for 2 turns: it is in Resistance and cannot heal. Each further hit starts the 2 turns again. If his side captures it during the siege, all military units of the former owner within 5 tiles take 30 damage, which can kill them. |
| Modu Chanyu of the Xiongnu | Chariot Archer | *Whistling Arrows*: +30% Combat Strength, also for his ranged attacks, and 6 Movement from the start. After every tile he moves, he shoots at a random adjacent enemy unit for 50% of his ranged damage. These shots use up no attacks and have no limit per turn. |

### Distance of new kings

A king never rises right beside a civilization. `SQL/Settings.sql` has one number for each map size: a camp can only become a king's city if it is at least this many tiles away from every city of a civilization, human or computer.

| Map size | Tiles |
|---|---|
| Duel, Tiny, Small, Standard, Large, Huge | 6 |

- To change it, edit the number of the size in the lines `UPDATE Worlds SET BarbarianKingCityDistance = ...`. 0 = no distance, he can rise anywhere. A bigger number also means fewer kings. The number in the Civilopedia does not change with it.
- City-states do not count.
- Only the moment when he rises matters. Nothing happens if somebody settles closer to him later.
- Map sizes that other mods add have the number of the next smaller size here.

### Theodoric's tactics

The units are named after their Super Power promotions. Unique units count like the unit they replace. Armor and naval units teach nothing. He learns each tactic once, and keeps it when upgraded.

| Defeated unit | Tactic | Effect |
|---|---|---|
| Melee or Gunpowder Infantry | Testudo | +25% Combat Strength when defending against ranged attacks. |
| Anti-Mounted Units (spearmen, pikemen) | Pike Wall | +50% Combat Strength against Heavy Mounted Units. |
| Heavy Mounted Units | Forced March | +1 Movement. |
| Hit-and-Run Units (chariot archers, light cavalry) | Hit and Run | Can move after attacking. |
| Land Ranged Units (archers) | Archery | Can make ranged attacks at 1 tile. His Ranged Strength equals his Combat Strength. |
| Siege Weapons | Siegecraft | +50% Combat Strength when attacking cities. |
| Scouts and Explorers | Pathfinding | +2 Sight. |

### Alfred's burhs

- A burh is a Citadel with an immobile garrison. It is finished at once, even on unowned or enemy land.
- The garrison costs 4 extra Gold per turn. If it is destroyed, the Citadel is lost with it.
- Outside your borders the garrison loses 50 HP per turn. While Alfred stays in a burh or Citadel, its garrison heals 50 HP per turn, which makes up for the loss.

## Difficulty

Super Power gives the levels new names. The table has both.

| Level | In Super Power | Units cost the king's city | Troops of a tribe | Combat Strength of its land units against cities |
|---|---|---|---|---|
| Settler | Microstate | 100%* | 20 | +10% |
| Chieftain | Small Powers | 100%* | 20 | +20% |
| Warlord | Middle Powers | 100%* | 20 | +30% |
| Prince | Rising Powers | 100%* | 20 | +40% |
| King | Regional Powers | 100%* | 20 | +50% |
| Emperor | Great Powers | 75%* | 25 | +60% |
| Immortal | Potential Superpowers | 66%* | 30 | +70% |
| Deity | Superpowers | 66%* | 40 | +80% |

If another mod adds levels above Deity, their tribes are as large as on Deity, and each level adds 10% more Combat Strength against cities: +90% on the ninth level and +100% on the tenth.

**Cities of human players.** Against them the bonus never exceeds that of Prince: +40% on King, Emperor, Immortal, Deity and any level above. On higher levels computer players have advantages of their own that make up for the full bonus, and you have none. City-states meet the full bonus.

- Whoever controls the civilization at that moment counts. In hot seat every human player is protected. A civilization that the computer plays, during autoplay or after a player has left a multiplayer game, meets the full bonus until a human takes it back.
- The level is `BARBARIAN_TRIBE_CITY_ATTACK_HUMAN_LEVEL` in `SQL/Settings.sql`.

Ships and kings at sea do not get this bonus on any level.

\* As for computer players, 1 to 10% less in every later era: 1% on Warlord, 2% on Prince, 5% on King, 7% on Emperor, 9% on Immortal and 10% on Deity.

## Tribes at war

Once per turn a king decides what his tribe does. Turns are for Standard speed. Only the turns of a siege are the same on every speed, because units do not move slower on slower speeds: the 8 turns in the table, and the 16 turns after which the tribe looks for another city.

| | Gather | Raid | Invade |
|---|---|---|---|
| **Needs** | – | 5 units besides the guards | 8 units besides the guards, and a city that they expect to take within 8 turns |
| **Range** | around his city | 12 tiles, ships 20 | 20 tiles |
| **Goal** | grow | pillage the land around a city | take city after city |
| **Lasts** | until he can raid or invade | 10 turns | at least 20 turns, counted again from each city that falls |

- **Guards.** Two units always stay at the king's own city. At a captured city that the tribe holds, up to two stay, but only if enough troops are near: they come from units within 3 tiles, and the army keeps at least 4.
- **Rest.** After a campaign the tribe rests for 5 turns.

**Which city?** The one that falls soonest, the march included.

- He looks for a city that no other king is after, unless that king is further away from it. If there is none, two tribes go for the same city. Kings on land and kings at sea count separately.
- City-states count for more: a city of theirs that takes 9 turns to reach and take counts like a civilization's that takes 6. Raiders prefer them, too.
- If no civilization or city-state is within 20 tiles any more, he looks as far as 40 tiles, but only at civilizations and city-states that no other tribe of his kind, on land or at sea, is after.

**An invasion does not stop halfway.** It goes on with the next city of the same civilization. Losses or an attack on their home do not call the army back. New troops follow it in groups of 3. It ends early only when fewer than 3 units are left, when the king is beaten, or when there is no city left to go for.

**A raid can grow into an invasion** as soon as the tribe is strong enough. It ends early when the raiders have lost half their strength or there is nothing left to pillage.

**Sieges.** The land units of a tribe have +10% Combat Strength against cities on Settler, and 10% more on every higher level, up to +80% on Deity, but never more than +40% against the cities of human players. Its ships and kings at sea do not.

1. They meet 4 tiles away. Once half of them or the king are there, they wait at most 3 turns for latecomers. If half would be more, 8 units are enough for an invasion and 5 for a raid.
2. They clear the way to the city and storm it together once their blows are enough. Everyone who has a place beside the city takes it first, and only the others plunder.
3. Wounded units fall back to the king. They regain 10 HP per turn next to him, also abroad, and in or next to a city of the tribe. Apart from what pillaging heals, they regain HP nowhere else. The king himself regains 10 HP per turn everywhere.
4. The king fights in the front line until he is down to half his HP, but keeps away from places where the enemies in sight could kill him in their next turn.

**What becomes of the cities:**

- They burn, except with [Raging Barbarians](#raging-barbarians). Each one gives the whole tribe +10% Combat Strength and +10 HP for good, also the units that it trains later, up to 5 times. A king who changes sides loses this.
- The original capital of a civilization cannot burn. The tribe holds it as a second base and trains troops there, too. Meanwhile it has +25% Combat Strength against that civilization and does not rest between two campaigns. Take the capital back, and the bonus is gone.
- Holy cities, and all others that the game does not allow to be razed, are held as well, but without this bonus.
- So is the capital of a city-state, which falls with it. Whoever frees the city can give it back to the city-state.

**No free units.** The tribe gets no free unit for a city that it takes, whether it holds or burns it, and none for pillaging. This is the same with Raging Barbarians.

**Pillaging speeds up training.** When the tribe pillages an improvement or a trade route, the unit that the king's own city is training gets 30% of its cost at once. Only the first pillaging of a turn counts, it works once for each unit, and never for anything but units. If the city trains nobody, because the tribe is at its limit, the next unit gets it. With Raging Barbarians it is 100% of the cost, so the unit is ready on the city's next turn.

**Kings at sea.** Rollo and Genseric train three ships for each land unit. They lead their fleets against cities on the coast, pillage fishing boats and plunder trade routes at sea, while their land units guard the base.

**Kings on land.** The others train one ship in four if they live by the sea. They fight on land, and only cross the sea with their troops when there is no city left to go for on their landmass, and barbarians know how to embark.

**Their kind.** Each king on land prefers troops of his own kind and trains them twice as often as usual:

| King | Trains more |
|---|---|
| Vercingetorix, Theodoric, Alfred | Heavy infantry |
| Fritigern, Arminius | Heavy cavalry |
| Modu | Light cavalry (early on the barbarians' axmen) |

Strong units are likelier anyway, so every tribe still has much heavy cavalry.

**Warnings.** You are warned when a tribe sets out for one of your cities or for a city-state allied with you. Everyone who has explored the place hears when a king rises and when barbarians burn or hold a city. The player who lost the city always does.

## Raging Barbarians

With this game option a king builds an empire. Everything else stays as described above, also how he gains strength and levels.

- **He keeps every city that he takes**, of civilizations and of city-states. Each one trains troops for his tribe, up to the same limit for all of them together.
- **The bonus comes from the cities that he holds:** +10% Combat Strength and +10 HP for each, up to 5. His own first city does not count. If he loses a city, the bonus shrinks.
- **Whoever defeats him gets everything:** the king, his first city and every other city that he holds. Defeating him in battle or taking his first city both count. Any other city falls on its own. If a city-state defeats him, he is gone, and his cities stay barbarian without a king.
- **Pillaging feeds the tribe.** A unit that pillages an improvement or a trade route regains 30 HP, and each other unit of the tribe within 2 tiles regains 5 HP. Once per turn a city of the king, his first one before the others, gets a pillaged tile repaired. If there is none, it gets an improvement, or a new tile if no city has one left to improve. It also gets a Food or Production building. This also works at the troop limit.
- One unit guards each captured city if enough troops are near, and two still guard his first.
- Original capitals and holy cities keep their rules: +25% against the founder of a capital, and the city of a city-state can be given back.
- The cities come as conquests. They have resistance, lose half of their population, and cost happiness, all in the same turn. The buildings that pillaging can bring stay in them.

## In the game

The Civilopedia explains the kings in six articles at the end of *Game Concepts*, *Ruins and Barbarians*. Each king has a page of his own under *Units*, in the Ancient Era.

All numbers are in `SQL/Settings.sql` and `SQL/BarbarianKings.sql`. The texts in the game name the defaults and do not change when you edit them.

## Build

```
python -m civ5_mod_builder --from "Barbarian King (v 1)/Barbarian King (v 1).civ5proj" --to <MODS folder>
```

## 中文

新玩家请先看 [README.txt](README.txt)：安装方法、主要特色和新手建议。

八位蛮王从蛮族营地中崛起，筑城称雄，率部族四处征战。击败他们，便能收归己用。

本模组是超级大国（Super Power）的附属模组，需要 `(1) CIV5MPDLL` v72 或更新版本，以及 `(2) Super Power` v11 或更新版本，启用即可生效。

**需要哪个 CIV5MPDLL**：CIV5MPDLL v72，构建版本 `d1043ccf` 或更新。最早的 v72（构建版本 `20e7a40d`，“v72rel”）版本号相同，但缺少 [PR #94](https://github.com/YANYVDU/CIV5MPDLL/pull/94)，不能使用：游戏不会报错，却会跳过本模组的大部分设置，蛮王会比本文所述强得多。超级大国也请使用最新的 v11，即 V11.1 或更新版本。

请同时更新 CIV5MPDLL 和配套的数据库脚本，所用版本须包含晋升重做。DLL 提供通用规则，本模组通过 SQL 配置每位蛮王的技能、代价与奖励。需要 UnitPromotions_KillRewards 表和 BarbarianCity_PlunderBuildings 表、KeepBaseCombatOnUpgrade 晋升字段，HandicapInfos 的 BarbarianTribeMaxUnitsChange 和 BarbarianTribeCityAttackChange 字段、Worlds 的 BarbarianKingCityDistance 字段，以及 BARBARIAN_TRIBE_CITY_ATTACK_SHIP_PERCENT、BARBARIAN_TRIBE_CITY_ATTACK_HUMAN_LEVEL、BARBARIAN_TRIBE_BURNED_CITY_UNITS、BARBARIAN_TRIBE_PILLAGE_TRAINING_PERCENT 和 BARBARIAN_TRIBE_RAGING_PILLAGE_TRAINING_PERCENT 五项 Defines。

### 概览

- **更多蛮族**：营地更多，重生更快，每个营地的出兵频率约为原来的两倍。AI 不再拥有对蛮族的战斗加成，而在超级大国（Super Power）中为 +60%；玩家在最低两档难度下的加成保留。
- **狂暴野蛮人**：开启该游戏选项后，营地会更早出现、更快出兵，蛮王不再焚城，而是建立自己的帝国。详见[狂暴野蛮人](#狂暴野蛮人)。该选项不再使单位对蛮族+25%战斗力。
- **蛮族之王**：从第5回合起（标准速度），若附近有文明或城邦，且营地与任何文明（玩家或 AI）的城市相距至少6格，蛮族营地可能变为由蛮王统治的城市。城邦不计入该距离；蛮王出现后再有人在近处建城，也不受影响。各地图尺寸的距离可以自行修改，见[新蛮王的距离](#新蛮王的距离)。每个营地独立判定，因此前期就会出现多位蛮王：在有城邦的标准地图测试对局中，平均到第10回合约有2位，第20回合约4位，第30回合约6位，第40回合7至8位，地图较小时更少。起始回合与概率像建筑花费一样随游戏速度变化。
- **部族**：蛮王城市训练的部队组成他的部族，只听他号令。城市自带城墙、军营和军械所，只训练军事单位，训练速度+100%，此后每进入一个新时代再+100%，以跟上单位造价的上涨。部族兵力达到20个单位时（不含蛮王），城市暂停安排新的训练。未开启“狂暴野蛮人”时，部族占据的其他城市各自仍可能使兵力超出上限一个单位。营地的蛮族与部族无关，行为照旧。
- **争夺蛮王城市**：AI 会像对其他文明作战时那样，有计划地围攻蛮王占据的城市，并最看重蛮王自己的城市。AI 只从陆路进攻，且只会在兵力有余时出征，只了解自己已发现的城市，会在本土留下守军，并优先应对不利的战争。
- **难度**：蛮王与 AI 齐头并进，蛮王城市训练单位享有与 AI 相同的折扣。难度每高一级，部族的陆军攻城更强，但攻击人类玩家的城市时不超过“地区势力”（Prince）的水平；“一方霸主”（Emperor）及以上难度，部族规模也更大。详见[难度](#难度)。
- **入侵**：蛮王会亲率部族攻打文明和城邦的城市，并逐一焚毁，玩家与 AI 一视同仁。开启“狂暴野蛮人”时则会占据这些城市。
- **收服蛮王**：击败蛮王或攻占他的城市，人与城都归你所有。
  - 归降时生命值为一半，下回合起可以行动。
  - 战斗力、移动力、经验、等级和晋升全部保留，海军蛮王仍可驶入远洋。
  - 升级费用与普通单位相同。升级时基础战斗力和移动力不会降低，也会保留自己的名字。
  - 不会因缺少金钱而被解散。
  - 他的部族随之瓦解，残部变为普通蛮族。
  - 部族占据的其他城市（如原始首都）仍归蛮族。开启“狂暴野蛮人”时则全部归你所有。
  - 只有文明能收服蛮王。若他死于城邦之手，便就此消失，他的城市会继续抵抗。

### 八位蛮王

每位蛮王每局最多出现一次，两位海军蛮王只出现在海边。归降之前，他会不断成长：

- **战斗力与移动力**：随蛮族科技提升，与蛮族已掌握的同类最强单位看齐。弗里提根与阿米尼乌斯可成长为坦克。
- **远洋**：蛮族掌握护卫舰后，罗洛与盖萨里克便能驶入远洋。
- **经验**：在每次战斗中获得经验、提升等级并选择晋升，速度不受难度影响，但不会选择治疗自身的晋升。他的部队和其他蛮族不会获得经验。

所有蛮王都拥有两项晋升：

- **蛮族之王**：+50%战斗力，+50最大生命值。升级时基础战斗力和移动力不会降低，不会因缺少金钱而被解散。罗洛和盖萨里克的战船起点远强于其他蛮王，因此改为**蛮族之王（海军）**：仅+25%战斗力，其余相同。
- **快速学习**（来自超级大国）：获取经验速度加倍，归降之前同样有效。

| 蛮王 | 兵种 | 特色晋升 |
|---|---|---|
| 高卢 · 维钦托利 | 剑士 | **遇强则强**：自身基础战斗力提高，数值为2格内所有可见敌方单位基础战斗力之和的10%。 |
| 西哥特 · 弗里提根 | 骑手 | **阿德里安堡铁骑**：+1移动力，每回合可额外攻击1次。可攻击后移动，攻击城市不会失去所有移动力。劫掠不消耗移动力；劫掠改良设施时，金钱收益+100%，并额外回复20生命值。 |
| 东哥特 · 狄奥多里克大帝 | 剑士 | **罗马继承者**：消灭各类单位后永久习得对应战术，进攻、防守均可。详见下表。 |
| 切鲁西 · 阿米尼乌斯 | 骑手 | **条顿堡伏击**：在森林和丛林中隐形，能够发现隐形单位。移动时忽略森林和丛林的额外消耗，丘陵与河流的消耗不变。每回合首次攻击若从森林或丛林中发起，额外造成25点固定伤害。 |
| 维京 · 罗洛 | 三列桨战船 | **塞纳河劫掠者**：+50最大生命值。劫掠改良设施或攻击城市时，再随机劫掠该城至多2处改良设施，每处均可获得金钱并回复25生命值。 |
| 撒克逊 · 阿尔弗雷德大帝 | 剑士 | **威塞克斯堡寨**：可对1格内的目标进行远程攻击，远程战斗力等同于自身战斗力。每5回合可修建一座堡寨，详见下文。 |
| 汪达尔 · 盖萨里克 | 三列桨战船 | **洗劫罗马**：+50最大生命值。对城市造成伤害后，使其被围2回合：陷入抵抗，且无法回复生命值，再次命中则重新计时。被围期间己方攻占该城，5格内原城主的所有军事单位受到30点固定伤害，可致死。 |
| 匈奴 · 冒顿单于 | 战车射手 | **鸣镝**：+30%战斗力，远程攻击同样有效；初始移动力为6。每移动一格，便随机射击一个相邻敌方单位，造成远程攻击伤害的50%。不消耗攻击次数，每回合次数不限。 |

#### 新蛮王的距离

蛮王不会在文明的城市旁边崛起。`SQL/Settings.sql` 为每种地图尺寸各设一个数值：只有与所有文明（玩家或 AI）的城市相距至少这么多格，营地才可能变为蛮王的城市。

| 地图尺寸 | 格数 |
|---|---|
| 擂台、极小、较小、标准、较大、极大 | 6 |

- 如需修改，请在 `UPDATE Worlds SET BarbarianKingCityDistance = ...` 各行中改动对应尺寸的数值。0 = 不限距离，可在任何地方崛起。数值越大，蛮王也越少。百科中的数字不会随之改变。
- 城邦不计入。
- 只在蛮王崛起的那一刻判定，之后有人在更近处建城也不受影响。
- 其他模组新增的地图尺寸采用比它小的尺寸中最大一种的数值。

#### 狄奥多里克的七种战术

兵种名称以超级大国的晋升为准。特色单位按其替代的单位判定。消灭装甲和海军单位不会习得战术。每种战术只学一次，升级后保留。

| 消灭的单位 | 战术 | 效果 |
|---|---|---|
| 重装步兵、火药步兵 | 龟甲阵 | 防御远程攻击时+25%战斗力。 |
| 方阵步兵（矛兵、长枪兵等） | 长枪阵 | 对重装骑兵+50%战斗力。 |
| 重装骑兵 | 疾行 | +1移动力。 |
| 骑射单位（战车射手等） | 游击 | 可攻击后移动。 |
| 陆军远程（弓手等） | 弓术 | 可对1格内的目标进行远程攻击，远程战斗力等同于自身战斗力。 |
| 攻城武器 | 攻城术 | 攻击城市时+50%战斗力。 |
| 侦察兵、探险家 | 探路 | +2视野。 |

#### 阿尔弗雷德的堡寨

- 堡寨是一座带有守军的军事要塞，守军无法移动。立即建成，无主之地和敌方领土上也可修建。
- 守军每回合额外消耗4金钱维护费。守军被消灭后，军事要塞随之消失。
- 处于境外时，守军每回合-50生命值。阿尔弗雷德驻守堡寨或军事要塞时，其守军每回合回复50生命值，正好抵消。

### 难度

超级大国（Super Power）更改了难度名称，下表附上英文原名以便对照。

| 难度 | 蛮王城市的单位造价 | 部族兵力上限 | 陆军攻击城市的战斗力 |
|---|---|---|---|
| 弹丸之地（Settler） | 100%* | 20 | +10% |
| 蕞尔小邦（Chieftain） | 100%* | 20 | +20% |
| 小国寡民（Warlord） | 100%* | 20 | +30% |
| 地区势力（Prince） | 100%* | 20 | +40% |
| 千乘之国（King） | 100%* | 20 | +50% |
| 一方霸主（Emperor） | 75%* | 25 | +60% |
| 世界强权（Immortal） | 66%* | 30 | +70% |
| 超级大国（Deity） | 66%* | 40 | +80% |

如果其他模组在“超级大国”（Deity）之上增加难度，部族兵力上限与“超级大国”相同，陆军攻击城市的战斗力每级再+10%：第九级为+90%，第十级为+100%。

**人类玩家的城市**：攻击人类玩家的城市时，加成不超过“地区势力”（Prince）的水平，在更高难度下均为+40%。AI 在高难度下另有优势，足以抵消全额加成，玩家则没有。城邦仍面对全额加成。

- 以当时由谁操控该文明为准。热座模式下，每位人类玩家都受此保护。自动游戏期间，或多人游戏中有玩家离开后，由 AI 接管的文明将面对全额加成，直到人类玩家重新接手。
- 所依据的难度由 `SQL/Settings.sql` 中的 `BARBARIAN_TRIBE_CITY_ATTACK_HUMAN_LEVEL` 设定。

战船和海军蛮王在任何难度下都没有这项加成。

\* 与 AI 相同，此后每个时代再降低：小国寡民1%，地区势力2%，千乘之国5%，一方霸主7%，世界强权9%，超级大国10%。

### 部族的战争

蛮王每回合决定一次部族的行动。以下回合数以标准速度为准。只有攻城的回合数在任何速度下都相同，因为游戏速度变慢时，单位的移动并不会变慢：即表中的8回合，以及攻城满16回合后部族另寻目标的期限。

| | 集结 | 劫掠 | 入侵 |
|---|---|---|---|
| **条件** | 无 | 除守军外有5个单位 | 除守军外有8个单位，且有预计8回合内能攻下的城市 |
| **范围** | 蛮王城市周围 | 12格，舰队20格 | 20格 |
| **目标** | 积蓄兵力 | 洗劫一座城市周边的土地 | 逐一攻占城市 |
| **持续** | 直到可以劫掠或入侵 | 10回合 | 至少20回合，每攻下一座城市重新计算 |

- **守军**：蛮王自己的城市始终留守两个单位。部族占据的城市最多留守两个单位，且仅在附近兵力充足时才会留守：守军来自3格内的单位，大军至少保留4个单位。
- **休整**：每次出征结束后，部族休整5回合。

**选择目标**：优先攻打连行军在内最快能拿下的城市。

- 先找没有其他蛮王在攻打的城市；若另一位蛮王离那座城更远，则不必相让。实在没有其他目标时，两个部族会攻打同一座城市。陆上蛮王与海军蛮王分开计算。
- 城邦更受青睐：行军加攻城共需9回合的城邦城市，与共需6回合的文明城市同样诱人。劫掠时同样偏向城邦。
- 若20格内已没有文明或城邦，则扩大到40格，只选没有其他同类部族（陆上或海军）在攻打的文明或城邦。

**入侵不会半途而废**：攻下一座，便转向同一文明的下一座。损失兵力或老家遇袭都不会让大军撤回，新兵每满3个便前往增援。只有剩余不足3个单位、蛮王战败，或再无城市可攻时，入侵才会提前结束。

**劫掠可能升级为入侵**：兵力一旦足够，劫掠便转为入侵。若兵力折损过半，或已无可劫掠之物，则提前收兵。

**攻城**：“弹丸之地”难度下，部族的陆军攻击城市时+10%战斗力，难度每高一级再+10%，“超级大国”难度下为+80%，但攻击人类玩家的城市时最多+40%。战船和海军蛮王没有这项加成。

1. 部队在距城市4格处会合。半数部队或蛮王到达后，最多再等3回合。若半数超过8个单位（入侵）或5个单位（劫掠），到达8个或5个即可。
2. 随后清除挡路的守军，兵力足够后一同攻城。城边有位置的单位先就位，其余的才去劫掠。
3. 受伤的单位退到蛮王身边休整。蛮王身边（境外也有效）和部族城市内外一格，每回合回复10生命值；除劫掠带来的治疗外，其他地方无法回复。蛮王本人在任何地方每回合都能回复10生命值。
4. 蛮王亲自上阵，生命值降至一半才退下，但会避开可能在敌方下回合被击杀的位置。

**被攻下的城市**：

- 焚毁（开启[狂暴野蛮人](#狂暴野蛮人)时除外）。每焚毁一座城市，全族永久获得+10%战斗力和+10最大生命值，之后训练的单位同样享有，最多5次。蛮王归降后不保留这一加成。
- 文明的原始首都无法焚毁，由部族占领，作为第二座基地继续出兵。占领期间，该部族对这个文明+25%战斗力，并且不再休整，连续出征。夺回首都即可解除。
- 圣城和其他按游戏规则无法焚毁的城市同样由部族占领，但没有这一加成。
- 城邦的首都同样由部族占领，城邦随之覆灭。收复这座城市的文明可以将它归还给城邦。

**没有免费单位**：攻下城市后，无论占据还是焚毁，部族都不会获得免费单位。劫掠同样不会带来免费单位。开启“狂暴野蛮人”时也是如此。

**劫掠加快训练**：部族劫掠改良设施或商路时，蛮王自己城市正在训练的单位立即获得相当于其造价30%的进度。每回合只计第一次劫掠，每个单位只限一次，且只对单位有效。若部族已达兵力上限、城市没有训练单位，则留给下一个单位。开启“狂暴野蛮人”时为造价的100%，单位在该城下一回合即可完成。

**海军蛮王**：罗洛和盖萨里克的部队约四分之三是战船。他们率领舰队攻打沿海城市，劫掠渔船和海上商路，陆军则留守基地。

**陆上蛮王**：其余蛮王若临海，战船约占四分之一。他们在陆上作战，只有当本大陆已无城市可攻、且蛮族已掌握海运能力时，才会率军渡海。

**兵种偏好**：陆上蛮王训练本兵种的概率翻倍。

| 蛮王 | 偏好 |
|---|---|
| 维钦托利、狄奥多里克、阿尔弗雷德 | 重步兵 |
| 弗里提根、阿米尼乌斯 | 重骑兵 |
| 冒顿单于 | 轻骑兵（早期是蛮族斧兵） |

强力单位本来就更常见，所以各部族仍有不少重骑兵。

**消息**：部族向你的城市或你的盟友城邦出发时，你会收到警告。蛮王崛起、城市被蛮族焚毁或占领时，所有探索过该地的玩家都会收到消息，失去城市的一方必定收到。

### 狂暴野蛮人

开启该游戏选项后，蛮王会建立自己的帝国。其余规则不变，蛮王的成长与升级也与上文相同。

- **占据所有攻下的城市**，文明与城邦的城市都包括在内。每座城市都为部族训练部队，所有城市共用同一兵力上限。
- **加成来自占据的城市**：每座+10%战斗力和+10最大生命值，最多计5座，蛮王自己的第一座城市不计入。失去城市时，加成随之减少。
- **击败蛮王者接收一切**：蛮王本人、他的第一座城市，以及他占据的所有其他城市。在战斗中击败他，或攻占他的第一座城市，都算击败。攻占其他城市则只得到那一座。若蛮王被城邦击败，他会就此消失，他的城市仍归蛮族，但不再有蛮王。
- **以战养战**：劫掠改良设施或贸易路线的单位恢复30点生命值，2格内的部族其他单位各恢复5点；每回合一次，蛮王的城市（优先第一座）会先修复一处被劫掠的地块；若没有，则获得一处改良设施；若所有城市都已无可改良的地块，则获得一个新地块。此外还会获得一座食物或产能建筑。达到兵力上限时同样有效。
- 附近兵力充足时，每座攻占的城市由一个单位留守，第一座城市仍由两个单位留守。
- 原始首都和圣城保留原有规则：对首都的建立者战斗力+25%，城邦的城市可以归还。
- 这些城市按征服处理：会陷入抵抗，人口减半，并在同一回合内一起增加不满。劫掠所能带来的建筑会保留下来。

### 游戏内说明

百科“游戏概念”的“遗迹和蛮族”末尾有六篇关于蛮王的条目。每位蛮王在“单位”的“远古时代”中另有自己的条目。

所有数值都在 `SQL/Settings.sql` 和 `SQL/BarbarianKings.sql` 中。游戏内文字写的是默认数值，修改设置后不会随之改变。

# Barbarian King (v 1)

An add-on for Super Power. It needs `(1) CIV5MPDLL` and `(2) Super Power`. Enable it to switch everything below on.

Use this version with a CIV5MPDLL build that includes the promotion rework and its updated database schema. The DLL supplies the rules. This mod selects the abilities, costs and rewards in SQL. This version requires the UnitPromotions_KillRewards table, the KeepBaseCombatOnUpgrade promotion field, and the fields BarbarianTribeMaxUnitsChange and BarbarianTribeCityAttackChange of HandicapInfos.

- **More barbarians.** There are more camps, they return faster, and each one sends out troops about twice as often. Computer players no longer have a bonus against barbarians (+60% in Super Power). Human players keep theirs on the two lowest levels.
- **Raging Barbarians.** With this game option camps start earlier and send out units faster, and kings conquer: they keep the cities that they capture instead of burning them, and whoever defeats a king takes his whole empire (see [Raging Barbarians](#raging-barbarians)). The option no longer gives units +25% against barbarians.
- **Barbarian Kings.** From turn 5 on at Standard speed, a camp can turn into a city ruled by a king, if a civilization or a city-state is in his reach. Every camp tries on its own, so several kings rise early: in test games on Standard maps with city-states there were on average 1 king by turn 10, 4 by turn 20, 6 by turn 30 and 7 by turn 40. The first turn and the chance follow the game speed like the cost of buildings.
- **Tribes.** The city trains only military units, 3 times as fast as normal (+200%), and faster still in every later era (+100% each), because units cost more and more. They follow their king alone. At 20 troops, excluding the king, the tribe stops ordering new units and receiving pillage reinforcements. Barbarians from camps live as before.
- **Difficulty.** Kings keep up with the computer players: their cities train with the same discount on units as those have on the difficulty level of the game. Tribes are also stronger against cities on every higher level, and larger from Emperor on. See the table below.
- **Invasions.** The king leads his tribe against the cities of civilizations, human or AI, and of city-states, and burns them down one after the other. With Raging Barbarians he keeps them.
- **Win him over.** Defeat the king or take his city, and both are yours. He keeps his learned promotions and never loses base Combat Strength on upgrade. He cannot be disbanded for lack of gold. His tribe falls apart, and its units become ordinary barbarians.

## The kings

All of them have the promotion *Barbarian King*: +50% Combat Strength and +50 HP. They also have Super Power's *Quick Study*, which doubles the experience they gain. Barbarians gain none, so it starts to count when you win a king over. Each king appears at most once per game, the two with ships only by the sea. While he is wild he grows as strong as the best unit of his kind that barbarians know.

| King | Fights as | Ability |
|---|---|---|
| Vercingetorix of the Gauls | Swordsman | *Rise to the Challenge*: gains 10% of the base Combat Strength of all visible enemies within 2 tiles. |
| Fritigern of the Visigoths | Horseman | *Riders of Adrianople* +1 Movement and one extra attack per turn. Can move after attacking, keeps remaining Movement when attacking cities and pillages for free. Pillaging an improvement grants +100% Gold and heals 20 extra HP. |
| Theodoric the Great of the Ostrogoths | Swordsman | *Heir of Rome* Learns one permanent tactic per defeated unit line, including kills on defense. See the table below. |
| Arminius of the Cherusci | Horseman | *Ambush of Teutoburg* Concealed in forests and jungles and ignores their extra movement cost. The first attack of the turn deals 25 extra damage if launched from either. |
| Rollo of the Vikings | Trireme | *Raiders of the Seine* +100 HP and +75% against cities. Pillaging an improvement or attacking a city raids up to 2 more improvements of that city. Each grants Gold and healing. |
| Alfred the Great of the Saxons | Swordsman | *Burhs of Wessex*: ranged attacks at 1 tile. Builds a fort with a garrison at once, even outside your borders, every 5 turns. |
| Genseric of the Vandals | Trireme | *Sack of Rome* +100 HP and +75% against cities. Damaging a city forces 2 turns of Resistance and prevents healing. Further hits reset the timer. If his side captures it during the siege, all military units of the former owner within 5 tiles take 30 damage. |
| Modu Chanyu of the Xiongnu | Chariot Archer | *Whistling Arrows* Fires at a random adjacent enemy after every tile moved, dealing 50% of ranged attack damage. No turn limit or attack cost. |

### Theodoric's tactics

Unique replacements count as their parent class. Armor and naval units teach no tactics. Repeated kills never stack a tactic, and learned tactics survive upgrades.

| Defeated unit line | Tactic | Effect |
|---|---|---|
| Heavy infantry | Testudo | +25% Combat Strength when defending against ranged attacks. |
| Spearmen | Pike Wall | +50% Combat Strength against heavy cavalry. |
| Heavy cavalry | Forced March | +1 Movement. |
| Light cavalry | Hit and Run | Can move after attacking. |
| Archers | Archery | Can attack at a range of 1 tile with Ranged Strength equal to his Combat Strength. |
| Siege units | Siegecraft | +50% Combat Strength when attacking cities. |
| Scouts | Pathfinding | +2 Sight. |

## Difficulty

| Level | Units cost the king's city | Troops of a tribe | Combat Strength against cities |
|---|---|---|---|
| Settler | 100%* | 20 | +125% |
| Chieftain | 100%* | 20 | +150% |
| Warlord | 100%* | 20 | +175% |
| Prince | 100%* | 20 | +200% |
| King | 100%* | 20 | +225% |
| Emperor | 75%* | 25 | +250% |
| Immortal | 66%* | 30 | +275% |
| Deity | 66%* | 40 | +300% |

If another mod adds levels above Deity, their tribes are as large as on Deity, and each level adds 25% more Combat Strength against cities: +325% on the ninth level and +350% on the tenth.

\* As for computer players, 1 to 10% less in every later era: 1% on Warlord, 2% on Prince, 5% on King, 7% on Emperor, 9% on Immortal and 10% on Deity.

## Tribes at war

Once per turn a king decides what his tribe does. Turns are for Standard speed.

- **Gather.** New troops stay around his city. Two of them always guard it.
- **Invade.** With at least 8 units besides these guards he goes for a city within 20 tiles that they can expect to take within 8 turns. He picks one that no other king is after, unless that king is further away from it. If there is none, two tribes go for the same city. City-states count for more: a city of theirs that takes 9 turns to reach and take counts like a civilization's that takes 6. If no civilization or city-state is that close any more, he looks as far as 40 tiles, at one that no other tribe is after.
- **Raid.** With at least 5 units besides the guards, but none of that in sight, he pillages the land around a city within 12 tiles for 10 turns, here too rather one of a city-state.

**An invasion does not stop halfway.** It lasts at least 20 turns, counted again from each city that falls, and goes on with the next city of the same civilization. Losses or an attack on their home do not call the army back. New troops follow it in groups of 3. It ends early only when fewer than 3 units are left, or when the king is beaten.

**Sieges.** Tribes have +125% Combat Strength against cities on Settler, and 25% more on every higher level, up to +300% on Deity. They meet 4 tiles away and wait at most 3 turns for latecomers once half of them or the king are there. Then they clear the way to the city and storm it together once their blows are enough. Wounded units fall back to the king, next to whom they regain 10 HP per turn, also abroad. Everyone who has a place beside the city takes it first, and only the others plunder. The king fights in the front line until he is down to half his HP, but keeps away from places where the enemies in sight could kill him in their next turn.

**What becomes of the cities:**

- They burn. Each one gives the whole tribe +20% Combat Strength and +20 HP for good, also the units that it trains later, up to 5 times. A king who changes sides loses this.
- The original capital of a civilization cannot burn. The tribe holds it as a second base and trains troops there, too. Meanwhile it has +50% Combat Strength against that civilization and does not rest between two campaigns. Take the capital back, and the bonus is gone. Holy cities are held as well.
- So is the capital of a city-state, which falls with it. Whoever frees the city can give it back to the city-state.

**Spoils.** Each city the tribe captures grants a free military unit, even if this takes the tribe above its limit (20 troops, more from Emperor on). Below the limit, pillaging an improvement or a trade route can also grant one unit per turn.

**Kings at sea.** Rollo and Genseric train three ships for each land unit. They lead their fleets against cities on the coast, pillage fishing boats and plunder trade routes at sea, while their land units guard the base. The other kings train one ship in four if they live by the sea. They fight on land, and only cross the sea with their troops when there is no city left to go for on their landmass, and barbarians know how to embark.

**Their kind.** The three kings who fight as Swordsmen train heavy infantry twice as often as other units, Fritigern and Arminius heavy cavalry, and Modu light cavalry (early on the barbarians' axmen). Strong units are likelier anyway, so every tribe still has much heavy cavalry.

You get a warning when a tribe sets out for one of your cities or for a city-state allied with you, and everybody hears of the cities that barbarians burn or hold.

## Raging Barbarians

With this game option a king builds an empire. Everything else stays as described above.

- **He keeps every city that he takes**, of civilizations and of city-states. Each one trains troops for his tribe, up to the same limit for all of them together.
- **The bonus comes from the cities that he holds:** +20% Combat Strength and +20 HP for each, up to 5. His own first city does not count. If he loses a city, the bonus shrinks.
- **Whoever defeats him gets everything:** the king, his first city and every other city that he holds. Defeating him in battle or taking his first city both count. Any other city falls on its own. If a city-state defeats him, he is gone, and his cities stay barbarian without a king.
- **Plunder feeds the tribe.** A unit that pillages an improvement or plunders a trade route regains 50 HP, its comrades within 2 tiles regain 25 HP each, and once per turn a city of the king, his first one before the others, gets an improvement (or a new tile, if it has none left to improve) and a Food or Production building.
- One unit guards each captured city, and two still guard his first.
- Original capitals and holy cities keep their rules: +50% against the founder of a capital, and the city of a city-state can be given back.
- The cities come as conquests. They have resistance, lose half of their population, and cost happiness, all in the same turn.

All numbers are in `SQL/Settings.sql` and `SQL/BarbarianKings.sql`.

## Build

```
python -m civ5_mod_builder --from "Barbarian King (v 1)/Barbarian King (v 1).civ5proj" --to <MODS folder>
```

## 中文

超级强权（Super Power）的附属模组，需要 `(1) CIV5MPDLL` 和 `(2) Super Power`。启用模组即可生效。

请同时更新 CIV5MPDLL 和配套的数据库脚本。DLL 提供通用规则，本模组通过 SQL 配置每位蛮王的技能与数值。本版需要 UnitPromotions_KillRewards 表、KeepBaseCombatOnUpgrade 晋升字段，以及 HandicapInfos 的 BarbarianTribeMaxUnitsChange 和 BarbarianTribeCityAttackChange 字段。

- **更多蛮族**：营地更多，重生更快，每个营地的出兵频率约为原来的两倍。AI 不再拥有对蛮族的战斗加成（超级强权中为 +60%）；玩家在最低两档难度下的加成保留。
- **狂暴野蛮人**：开启该游戏选项后，蛮族营地会更早、更快地出兵；蛮王会占据攻下的城市，而不再将其焚毁；击败蛮王者将接收他的整个帝国（详见下文“狂暴野蛮人”）。该选项不再使单位对蛮族+25%战斗力。
- **蛮族之王**：从第5回合起（标准速度），若附近有文明或城邦，蛮族营地可能变为由蛮族之王统治的城市。每个营地独立判定，因此前期就会出现多位蛮王：在有城邦的标准地图测试对局中，平均第10回合前约有1位，第20回合前约有4位，第30回合前约有6位，第40回合前约有7位。起始回合与概率像建筑花费一样随游戏速度变化。
- **部族**：蛮族城市只训练军事单位，训练速度+200%，此后每进入一个新时代再+100%，以跟上单位造价的上涨。这些单位只听从本部族蛮王的号令。部族兵力达到20个单位时（不含蛮王），城市暂停安排新的训练，劫掠也不再提供援军。营地的蛮族与部族无关，行为照旧。
- **难度**：蛮王与AI齐头并进：蛮族城市训练单位时，享有AI在当前难度下的同等折扣。难度每高一级，部族攻城更强；皇帝及以上难度，部族规模也更大。详见下表。
- **入侵**：蛮王会亲率部族攻打文明和城邦的城市，并逐一焚毁，玩家与AI一视同仁。开启“狂暴野蛮人”时则会占据这些城市。
- **收服蛮王**：击败蛮王或攻占他的城市，二者都将归你所有。归降后保留已习得的晋升。每次升级都保留较高的基础战斗力，也不会因缺少金钱而被解散。他的部族随之瓦解，残部变为普通蛮族。

### 八位蛮王

所有蛮王都拥有晋升“蛮族之王”：+50%战斗力，+50最大生命值；以及超级强权的“快速学习”：获取经验速度加倍。蛮族单位无法获得经验，因此归降后才会生效。每位蛮王每局最多出现一次，两位海军蛮王只出现在海边。由蛮族控制时，他的战斗力会提升至蛮族已掌握的同类最强单位。

| 蛮王 | 兵种 | 特色晋升 |
|---|---|---|
| 高卢 · 维瑟盖塔里克斯 | 剑士 | **遇强则强**：获得周围2格内所有可见敌方单位基础战斗力之和的10%。 |
| 西哥特 · 弗里迪盖伦 | 骑手 | **阿德里安堡铁骑** 移动力+1，每回合可额外攻击一次。可攻击后移动，攻城保留剩余移动力。劫掠不耗移动力，劫掠改良设施时金钱收益+100%，额外恢复20点生命值。 |
| 东哥特 · 狄奥多里克大帝 | 剑士 | **罗马的继承者** 根据消灭的兵种永久习得战术，每种限一次，防守时也可习得。详见下表。 |
| 日耳曼 · 阿米尼乌斯 | 骑手 | **条顿堡伏击** 在森林和丛林中隐身，忽略林地的额外移动消耗。每回合首次攻击若从森林或丛林发动，额外造成25点固定伤害。 |
| 维京 · 罗洛 | 三列桨战船 | **塞纳河劫掠者** 最大生命值+100，攻城战斗力+75%。劫掠改良设施或攻击城市时，额外随机劫掠该城至多2处改良设施，每处均可获得金钱并回血。 |
| 撒克逊 · 阿尔弗雷德大帝 | 剑士 | **威塞克斯堡寨**：可对1格内的目标进行远程攻击；每5回合可立即建成一座带守军的堡寨，境外也可修建。 |
| 汪达尔 · 盖萨里克 | 三列桨战船 | **洗劫罗马** 最大生命值+100，攻城战斗力+75%。对城市造成伤害后，该城陷入抵抗且无法回血，持续2回合，重复命中刷新时长。期间己方攻占该城，城中心5格内原城主的所有军事单位受到30点固定伤害，可致死。 |
| 匈奴 · 冒顿单于 | 战车射手 | **鸣镝** 每移动一格，随机射击一个相邻敌方单位，造成远程攻击伤害的50%。不消耗攻击次数，每回合不限次数。 |

#### 狄奥多里克的七种战术

特色替代单位按原兵种类别判定。击败装甲和海军单位不会习得战术。同一种战术不叠加，升级时保留。

| 击败的兵种 | 战术 | 效果 |
|---|---|---|
| 重步兵 | 龟甲阵 | 防御远程攻击时+25%战斗力。 |
| 长枪兵 | 长枪阵 | 对重骑兵+50%战斗力。 |
| 重骑兵 | 疾行 | +1移动力。 |
| 游猎系 | 游击 | 攻击后可继续移动。 |
| 弓弩兵 | 弓术 | 可对1格内的目标进行远程攻击，远程战斗力等同于自身战斗力。 |
| 攻城器械 | 攻城术 | 攻击城市时+50%战斗力。 |
| 侦察兵 | 探路 | +2视野。 |

### 难度

| 难度 | 蛮族城市的单位造价 | 部族兵力上限 | 攻城战斗力 |
|---|---|---|---|
| 平民 | 100%* | 20 | +125% |
| 酋长 | 100%* | 20 | +150% |
| 军阀 | 100%* | 20 | +175% |
| 亲王 | 100%* | 20 | +200% |
| 国王 | 100%* | 20 | +225% |
| 皇帝 | 75%* | 25 | +250% |
| 圣人 | 66%* | 30 | +275% |
| 天神 | 66%* | 40 | +300% |

如果其他模组在天神之上增加难度，部族兵力上限与天神相同，攻城战斗力每级再+25%：第九级为+325%，第十级为+350%。

\* 与AI相同，此后每个时代再降低：军阀1%，亲王2%，国王5%，皇帝7%，圣人9%，天神10%。

### 部族的战争

蛮王每回合决定一次部族的战略。以下回合数以标准速度为准。

- **集结**：新兵留在蛮王城市周围，其中两个始终留守。
- **入侵**：除守军外的部队达到8个，且20格内有预计8回合内能攻下的城市时，发动入侵。优先选择没有其他蛮王在攻打的城市；若另一位蛮王离那座城更远，则不必让给他。实在没有其他目标时，两个部族会一同攻打同一座城市。城邦更受青睐：行军加攻城共需9回合的城邦城市，与共需6回合的文明城市同样诱人。若20格内已没有文明或城邦，则扩大到40格，只选其他部族都没在攻打的对象。
- **劫掠**：除守军外的部队达到5个、但还攻不下任何城市时，前往12格内的一座城市周边劫掠10回合，同样更偏向城邦。

**入侵不会半途而废**：每次入侵至少持续20回合，每攻下一座城市便重新计算，并继续攻打同一文明的下一座城市。损失兵力或老家遇袭都不会让大军撤回，新兵每满3个便前往增援。只有剩余不足3个单位，或蛮王战败，入侵才会提前结束。

**攻城**：部族攻城时，平民难度下战斗力+125%，难度每高一级再+25%，天神难度下为+300%。部队在距城市4格处会合，半数部队或蛮王到达后最多再等3回合，随后清除挡路的守军，兵力足够后一同攻城。受伤的单位退到蛮王身边休整，每回合恢复10点生命值，在境外也有效。城边有位置的单位先就位，其余的才去劫掠。蛮王亲自上阵，生命值降至一半才退下，但会避开可能在敌方下回合被击杀的位置。

**被攻下的城市**：

- 焚毁。每烧毁一座城市，全族永久获得+20%战斗力和+20最大生命值，之后训练的单位同样享有，最多5层。蛮王归降后不保留这一加成。
- 文明的原始首都无法焚毁，由部族占领，作为第二座基地继续出兵。占领期间，该族对这个文明的战斗力+50%，并且不再休整，连续出征。夺回首都即可解除。圣城同样由部族占领。
- 城邦的首都同样由部族占领，城邦随之覆灭。收复这座城市的文明可以将它归还给城邦。

**战利品**：每攻下一座城市，部族免费获得一个军事单位，允许突破兵力上限（20个，皇帝及以上难度更多）。未达上限时，劫掠改良设施或商路也能获得援军，每回合最多一个。

**海军蛮王**：罗洛和盖萨里克的部队约四分之三是战船。他们率领舰队攻打沿海城市，劫掠渔船和海上商路，陆军则留守基地。其余蛮王若临海，战船约占四分之一。他们在陆上作战，只有当本大陆已无城市可攻、且蛮族已掌握海运能力时，才会率军渡海。

**兵种偏好**：三位剑士蛮王的城市训练重步兵的概率翻倍，弗里迪盖伦和阿米尼乌斯是重骑兵，冒顿单于是轻骑兵（早期是蛮族斧兵）。强力单位本来就更常见，所以各部族仍有不少重骑兵。

部族向你的城市或你的盟友城邦出发时，你会收到警告；城市被蛮族焚毁或占领时，所有玩家都会收到消息。

### 狂暴野蛮人

开启该游戏选项后，蛮王会建立自己的帝国。其余规则不变。

- **占据所有攻下的城市**，文明与城邦的城市都包括在内。每座城市都为部族训练部队，所有城市共用同一兵力上限。
- **加成来自占据的城市**：每座+20%战斗力和+20最大生命值，最多计5座，蛮王自己的第一座城市不计入。失去城市时，加成随之减少。
- **击败蛮王者接收一切**：蛮王本人、他的第一座城市，以及他占据的所有其他城市。在战斗中击败他，或攻占他的第一座城市，都算击败。攻占其他城市则只得到那一座。若蛮王被城邦击败，他会就此消失，他的城市仍归蛮族，但不再有蛮王。
- **以战养战**：劫掠改良设施或贸易路线的单位恢复50点生命值，2格内的同部族单位各恢复25点；每回合一次，蛮王的城市（优先第一座）还会获得一处改良设施（若已无可改良的地块，则获得一个新地块）和一座食物或产能建筑。
- 每座攻占的城市由一个单位留守，第一座城市仍由两个单位留守。
- 原始首都和圣城保留原有规则：对首都的建立者战斗力+50%，城邦的城市可以归还。
- 这些城市按征服处理：会陷入抵抗，人口减半，并在同一回合内一起增加不满。

所有数值都在 `SQL/Settings.sql` 和 `SQL/BarbarianKings.sql` 中。

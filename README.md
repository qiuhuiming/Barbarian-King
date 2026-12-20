# Barbarian King (v 1)

An add-on for Super Power. It needs `(1) CIV5MPDLL` and `(2) Super Power`. Enable it to switch everything below on.

Update CIV5MPDLL together with this mod. The kings' abilities are rules in the DLL, and with an older one the mod cannot set them up.

- **More barbarians.** There are more camps, they return faster, and each one sends out troops about twice as often. In test games on Standard maps with city-states there were almost four times as many barbarian units around on turn 20, and about nine times as many on turn 40.
- **Barbarian Kings.** From turn 5 on at Standard speed, a camp can turn into a city ruled by a king. Every camp tries on its own, so several kings rise early: in test games on Standard maps with city-states there was about 1 by turn 10, 3 by turn 20, 6 by turn 40 and 7 by turn 60. The first turn and the chance follow the game speed like the cost of buildings. The city trains only military units, 11 times as fast as normal (+1000%), and stops while 20 barbarian units are within 5 tiles.
- **Raids.** A king gathers the barbarians around his city and sends them against a civilization in reach, human or AI.
- **Win him over.** Defeat the king or take his city, and both are yours. He keeps his promotions, also when you upgrade him, and he is never disbanded for lack of gold.

## The kings

All of them have the promotion *Barbarian King*: +50% Combat Strength and +50 HP. They also have Super Power's *Quick Study*, which doubles the experience they gain. Barbarians gain none, so it starts to count when you win a king over. Each king appears at most once per game, the two with ships only by the sea. While he is wild he guards his city, leaves it only for raids that look safe, and grows as strong as the best unit of his kind that barbarians know.

| King | Fights as | Ability |
|---|---|---|
| Vercingetorix of the Gauls | Swordsman | *Rise to the Challenge*: gains 10% of the base Combat Strength of all visible enemies within 2 tiles. |
| Fritigern of the Visigoths | Horseman | *Riders of Adrianople*: +1 Movement and +1 attack per turn. Can move after attacking, pillages for free, and keeps his Movement when attacking cities. |
| Theodoric the Great of the Ostrogoths | Swordsman | *Heir of Rome*: receives the useful promotions of every unit he kills. |
| Arminius of the Cherusci | Horseman | *Ambush of Teutoburg*: forest and jungle cost only 0.34 Movement. +20 damage on his first attack if he starts the turn in a forest. |
| Rollo of the Vikings | Trireme | *Raiders of the Seine*: +100 HP, +75% against cities. Each attack on a city pillages 2 improvements around it. |
| Alfred the Great of the Saxons | Swordsman | *Burhs of Wessex*: ranged attacks at 1 tile. Builds a fort with a garrison at once, even outside your borders, every 5 turns. |
| Genseric of the Vandals | Trireme | *Sack of Rome*: +100 HP, +75% against cities, steals Gold with every attack on a city. Half of the population of a city that he captures moves to your Capital. |
| Modu Chanyu of the Xiongnu | Chariot Archer | *Whistling Arrows*: after every tile he moves, a random enemy next to him takes 33% of the damage of his ranged attack. |

## Raids

A king's troops are the barbarians within 5 tiles of his city. Two of them stay as guards. With at least three others he sends a raid:

- **Target:** the city of a civilization within 12 tiles that they outmatch most. City-states are safe, and no two kings raid the same civilization at once.
- **Storm or pillage:** with 1.5 times its defense (the city and its owner's units within 3 tiles) they storm the city. If they are still too weak after 10 turns, they pillage the improvements around it and capture workers instead. Ships only help to storm.
- **Attack:** they meet 4 tiles from the city and attack together. A beaten city pays a ransom. Barbarians never keep it.
- **Way home:** they leave after 10 turns of fighting, after a ransom, or when half of their strength is gone. Next to the king's city they heal 10 HP per turn. His next raid comes at least 8 turns later.
- **The king** comes along if they have twice the defense. He stays behind the front line and goes home when he is down to half his HP.

You get a warning when raiders set out for one of your cities. Turns are for Standard speed. `BARBARIAN_RAID_RANGE` = 0 turns raids off, and `BARBARIAN_RAID_KING_PERCENT` = 0 keeps the kings at home.

All kings raid alike so far. None of them plans around his own ability yet.

All numbers are in `SQL/Settings.sql` and `SQL/BarbarianKings.sql`.

## Build

```
python -m civ5_mod_builder --from "Barbarian King (v 1)/Barbarian King (v 1).civ5proj" --to <MODS folder>
```

## 中文

超级强权（Super Power）的附属模组，需要 `(1) CIV5MPDLL` 和 `(2) Super Power`。启用模组即可生效。

请与 CIV5MPDLL 一同更新：蛮王的特色能力由 DLL 实现，旧版 DLL 无法加载这些内容。

- **更多蛮族**：营地更多，重生更快，每个营地的出兵频率约为原来的两倍。在有城邦的标准地图测试对局中，第20回合的蛮族单位接近原来的四倍，第40回合约为原来的九倍。
- **蛮族之王**：从第5回合起（标准速度），蛮族营地可能变为由蛮族之王统治的城市。每个营地独立判定，因此前期就会出现多位蛮王：在有城邦的标准地图测试对局中，第10回合前约有1位，第20回合前约有3位，第40回合前约有6位，第60回合前约有7位。起始回合与概率像建筑花费一样随游戏速度变化。蛮族城市只训练军事单位，训练速度+1000%；周围5格内的蛮族单位达到20个时暂停训练。
- **劫掠**：蛮王会召集城市周围的蛮族，向附近的文明发动劫掠，玩家与AI一视同仁。
- **收服蛮王**：击败蛮王或攻占他的城市，二者都将归你所有。归降或升级后，他的晋升均可继承，也不会因缺少金钱而被解散。

### 八位蛮王

所有蛮王都拥有晋升“蛮族之王”：+50%战斗力，+50最大生命值；以及超级强权的“快速学习”：获取经验速度加倍。蛮族单位无法获得经验，因此归降后才会生效。每位蛮王每局最多出现一次，两位海军蛮王只出现在海边。由蛮族控制时，他守卫自己的城市，只参加有把握的劫掠，战斗力会提升至蛮族已掌握的同类最强单位。

| 蛮王 | 兵种 | 特色晋升 |
|---|---|---|
| 高卢 · 维瑟盖塔里克斯 | 剑士 | **遇强则强**：获得周围2格内所有可见敌方单位基础战斗力之和的10%。 |
| 西哥特 · 弗里迪盖伦 | 骑手 | **阿德里安堡铁骑**：+1移动力，每回合可额外攻击一次，可攻击后移动，劫掠不消耗移动力，攻城不会失去所有移动力。 |
| 东哥特 · 狄奥多里克大帝 | 剑士 | **罗马的继承者**：消灭敌方单位后，获得其所有有益晋升。 |
| 日耳曼 · 阿米尼乌斯 | 骑手 | **条顿堡伏击**：进入森林或丛林仅消耗0.34移动力；若回合开始时位于森林，首次攻击固定伤害+20。 |
| 维京 · 罗洛 | 三列桨战船 | **塞纳河劫掠者**：+100最大生命值，攻城+75%战斗力，每次攻城随机劫掠该城市周围的两处改良设施。 |
| 撒克逊 · 阿尔弗雷德大帝 | 剑士 | **威塞克斯堡寨**：可对1格内的目标进行远程攻击；每5回合可立即建成一座带守军的堡寨，境外也可修建。 |
| 汪达尔 · 盖萨里克 | 三列桨战船 | **洗劫罗马**：+100最大生命值，攻城+75%战斗力，攻城劫掠大量金钱；由他攻占的城市，损失人口的一半迁往首都。 |
| 匈奴 · 冒顿单于 | 战车射手 | **鸣镝**：每移动一格，相邻的一个随机敌方单位受到其远程攻击伤害的33%。 |

### 劫掠

蛮王的部队是他城市周围5格内的蛮族单位，其中两个留守。其余单位达到三个时，他就会派兵出征：

- **目标**：12格内优势最大的文明城市。城邦不会成为目标，两位蛮王也不会同时劫掠同一个文明。
- **强攻或劫掠**：战斗力达到城防（城市及其3格内的守军）的1.5倍时，强攻城市；等待10回合后仍达不到，则改为劫掠城市周围的设施并俘虏工人。船只只参与强攻。
- **进攻**：部队在距城市4格处会合，再一同进攻。被击败的城市需支付赎金，蛮族不会占领城市。
- **撤退**：作战满10回合、获得赎金或损失一半战斗力后撤退。在蛮王城市旁，部队每回合恢复10点生命值。下一次出征至少在8回合之后。
- **蛮王**：部队战斗力达到城防的2倍时，蛮王会随军出征。他留在前线后方，生命值降至一半时返回。

敌军向你的城市出发时，你会收到警告。以上回合数以标准速度为准。将 `BARBARIAN_RAID_RANGE` 设为0可关闭劫掠；将 `BARBARIAN_RAID_KING_PERCENT` 设为0，蛮王便不会离开城市。

目前八位蛮王的劫掠方式相同，还不会针对自身能力制定战术。

所有数值都在 `SQL/Settings.sql` 和 `SQL/BarbarianKings.sql` 中。

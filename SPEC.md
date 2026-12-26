# Barbarian King: the specification

This file says what the Barbarian King mod (BK) does and why. Everybody builds and tests from it.

## What BK is for

In Super Power, barbarians are weak. A civilization can open with almost no army. BK ends that. Barbarians press early, and eight kings rise from their camps. Each king founds a city, gathers a tribe and goes to war. Whoever beats him wins him over.

The aims:

- **Early danger.** Without troops you do not survive a king. With too few you survive weakened. There is no safety net and no promised comeback.
- **A danger and a prize.** Every king can be won, with his city, his strength and his ability.
- **Every king plays differently.** New experiences come before perfect balance.
- **Two kinds of game.** Normally kings burn cities. With the game option Raging Barbarians they build empires.
- **A target for difficulty.** On Deity, 1 or 2 civilizations are destroyed by about turn 100.
- **Nothing changes without BK.**

## How to use this file

- **Numbers.** Every rule has a number, such as BK-12. A test can say "BK-12 fails". A number is never used again, also when its rule is gone. New rules get the next free number, in the section where they belong.
- **Status.** *live* = the rule is in the code of the mod or the DLL. *decided* = the owner has decided it, but it is not built. At the moment only BK-188 is *decided*.
- **Which DLL.** The rules need (1) CIV5MPDLL v72 or newer with [pull request 94](https://github.com/YANYVDU/CIV5MPDLL/pull/94) in it, so built from its master at commit `f50b6c2c` or later. The version number alone does not show this: `20e7a40d` ("v72rel") also says 72, but came before the pull request. With it the game skips most of `Settings.sql`.
- **Setting.** The name to search for, and its file:
  - **S** = `Barbarian King (v 1)/SQL/Settings.sql`
  - **K** = `Barbarian King (v 1)/SQL/BarbarianKings.sql`
  - **D** = `(1) CIV5MPDLL/DB/NewTableChanges.sql` in the DLL repo: a DLL default that BK does not change
  - **SP** = a number of Super Power or the original game that BK does not change
  - **code** = fixed in the DLL, no setting
- **Why.** Only reasons that were written down when the rule was made. Otherwise it says *not recorded*.
- **Changing a rule.** Change this file first, then the code, then the tests, then the README and the Civilopedia. If this file and the code differ, one of them has a bug: ask, do not guess.
- **Turns** are for Standard speed. BK-10 says which ones change with the speed. **Distances** are in tiles.

**Words.** A *tribe* is a king and the units that his cities trained. His *own city* is the one that rose with him. A *held city* is one that his tribe took and did not burn. *Kings at sea* are Rollo and Genseric, the other six are *kings on land*. *Raging* means a game with the option Raging Barbarians, *normal* one without it.

**Find a rule:** [Camps](#1-camps-and-barbarians-in-general) · [Rising](#2-how-kings-rise) · [The king](#3-the-king-himself) · [The eight kings](#4-the-eight-kings) · [Training](#5-training) · [Decisions](#6-how-a-tribe-decides) · [Sieges](#7-sieges) · [Healing](#8-healing-and-retreat) · [Pillaging](#9-pillaging) · [Burned and held cities](#10-burned-and-held-cities) · [Raging](#11-raging-barbarians) · [Difficulty](#12-difficulty-and-human-players) · [Defeating a king](#13-defeating-a-king) · [AI against kings](#14-ai-civilizations-against-kings) · [Messages](#15-messages) · [Without BK](#16-players-without-bk) · [Look](#17-the-look-of-the-kings) · [Turned down](#18-turned-down) · [Known limits](#19-known-limits)

## 1. Camps and barbarians in general

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-1 | More camps: one camp for so many land tiles that no civilization can see. | Duel 6, Tiny 9, Small 11, Standard 13, Large 15, Huge 17 (half of Super Power) | `FogTilesPerBarbarianCamp` S | More early pressure | live |
| BK-2 | Camps keep this distance from each other. | 4 (Super Power 7) | `BARBARIAN_CAMP_MINIMUM_DISTANCE_ANOTHER_CAMP` S | More early pressure | live |
| BK-3 | While camps are missing, a new one appears in 3 of 4 turns. | 4 (Super Power 2 = every other turn) | `BARBARIAN_CAMP_ODDS_OF_NEW_CAMP_SPAWNING` S | More early pressure | live |
| BK-4 | Camps send out units twice as often. | Wait in %: Quick 33, Standard 50, Epic 50, Marathon 75 (half of Super Power) | `BarbPercent` S | More early pressure | live |
| BK-5 | Camps appear only on land that no civilization can see. | – | code | not recorded | live |
| BK-6 | AI civilizations have no bonus against barbarians. | 0% (Super Power 60%) | `AIBarbarianBonus` S | With +60% even kings were harmless | live |
| BK-7 | Human players keep Super Power's bonus against barbarians on the two lowest levels. | Settler +40%, Chieftain +20%, others 0 | `BarbarianBonus` SP | not recorded | live |
| BK-8 | Camp barbarians cannot take a city. They rob gold and disappear, and the city stays with 1 HP. | up to 200 gold | `BARBARIAN_CITY_GOLD_RANSOM` SP | not recorded | live |
| BK-9 | Camps and their units do not belong to a tribe and follow no king. | – | code | not recorded | live |

Which turns follow the game speed is one rule for the whole mod:

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-10 | These turns change with the speed, like the cost of buildings: first turn and chance of kings, pause, waiting at the meeting place, length of raids and invasions. All other turns in this file are the same on every speed. | Quick 50%, Standard 100%, Epic 115%, Marathon 150% | `ConstructPercent` SP | Siege turns stay the same because units do not move slower on slower speeds | live |

## 2. How kings rise

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-11 | From this turn on, a camp can become the city of a king. | turn 5 | `BARBARIAN_CITY_START_TURN` S | At turn 10 the first king came too late for Super Power | live |
| BK-12 | Every camp tries on its own, every turn. | 3% | `BARBARIAN_CITY_CHANCE_PERCENT` S | Several kings rise early | live |
| BK-13 | The camp is at least this far from every city of a civilization, human or AI. | 6 on every map size, 0 = no limit | `BarbarianKingCityDistance` S | Not right beside a civilization. 8 on Huge maps was too far: hardly any land king came | live |
| BK-14 | City-states do not count for BK-13. | – | code | not recorded | live |
| BK-15 | BK-13 counts only when he rises. If somebody settles closer later, nothing happens. | – | code | not recorded | live |
| BK-16 | Map sizes of other mods use the number of the next smaller size. | – | code | not recorded | live |
| BK-17 | He needs a city of a civilization or city-state that he can reach: within the distance of an invasion and by a way of at most 40 steps. | 20 tiles | `BARBARIAN_INVASION_RANGE` S | Elsewhere he would only sit in his city | live |
| BK-18 | The camp must stand where the game allows a new city. | – | code | Camps may stand closer to a city than another city may | live |
| BK-19 | Each king comes at most once per game. | – | code | not recorded | live |
| BK-20 | Kings at sea rise only by the sea, and there each of them is twice as likely as a king on land. Kings on land can rise anywhere. | Weight inland and by the sea: land kings 100 and 50, sea kings 0 and 100 | `LandWeight`, `SeaWeight` K | not recorded | live |
| BK-21 | With the game option No Barbarians there are no kings. | – | code | not recorded | live |
| BK-22 | The new city has this population. | 3 | `BARBARIAN_CITY_POPULATION` S | not recorded | live |
| BK-23 | The new city has Walls, Barracks and an Armory. | – | `BarbarianCity_FreeBuildings` K | not recorded | live |
| BK-24 | The guard of the camp steps outside and becomes the first unit of the tribe. | – | code | The king takes his place in the city. He is no free unit, because he is already on the map | live |
| BK-25 | Nobody gets gold for a camp that becomes a city. | – | code | The camp was not cleared | live |

## 3. The king himself

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-26 | Kings on land have the promotion Barbarian King. | +50% Combat Strength, +50 HP | `PROMOTION_BARBARIAN_KING` K | not recorded | live |
| BK-27 | Kings at sea have Barbarian King (Naval) instead. | +25% Combat Strength, +50 HP | `PROMOTION_BARBARIAN_SEA_KING` K | A Trireme starts with strength 60, the land units with 18 to 26 | live |
| BK-28 | A wild king has the strength and Movement of the best unit of his line that barbarians know. He never falls below his own. Heavy cavalry goes on as armor. | – | `LineUnitClassType` K | not recorded | live |
| BK-29 | A king at sea can enter the ocean once a unit of his line that barbarians know can. | Frigate | code | not recorded | live |
| BK-30 | A wild king gains experience in fights, gains levels and chooses promotions. | 1 = on | `BARBARIAN_KING_GAINS_EXPERIENCE` S | He levels up like a hero, in normal and Raging games | live |
| BK-31 | Every king has Quick Study, which doubles his experience. | – | `PROMOTION_GAIN_EXPERIENCE` K | not recorded | live |
| BK-32 | A wild king learns at the same speed on every difficulty level. | – | code | not recorded | live |
| BK-33 | A wild king never chooses a promotion that heals him. | – | code | not recorded | live |
| BK-34 | His troops and other barbarians gain no experience. | – | code | not recorded | live |
| BK-35 | Nobody can train a king. | – | `Cost` -1 K | not recorded | live |
| BK-36 | A king uses no troop slot. | – | `NoTroopConsume` K | Super Power disbands new units above the troop limit | live |
| BK-37 | A king is never disbanded for lack of gold or by a tidy AI. Only his owner can disband him. | – | `NoAutoDisband` K | not recorded | live |
| BK-38 | A king keeps his base Combat Strength and Movement when he is upgraded. | – | `KeepBaseCombatOnUpgrade` K | not recorded | live |
| BK-39 | A wild king cannot be converted by faith or by the traits of civilizations. | – | code | not recorded | live |
| BK-40 | A king whom a civilization owns cannot be captured back by barbarians. | – | code | not recorded | live |
| BK-41 | At home the king fights enemies this close to his city. | 3 | `BARBARIAN_KING_LEASH` S | not recorded | live |
| BK-42 | Away from home the king goes nowhere without troops. | up to 3 of them within 2 tiles | code | not recorded | live |
| BK-43 | The king avoids places where the enemies he can see could kill him in their next turn. | – | code | not recorded | live |

## 4. The eight kings

All rows are in K, each under the name `PROMOTION_KING_` and the king. The start values are Super Power's.

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-44 | **Vercingetorix** starts as a Swordsman. *Defiance of Alesia*: he adds part of the base strength of every visible enemy combat unit nearby to his own. | strength 20, Movement 2. 10%, within 2 tiles | `NearbyEnemyStrengthPercent`, `NearbyEnemyStrengthRange` K | not recorded | live |
| BK-45 | **Fritigern** starts as a Horseman. *Riders of Adrianople*: more Movement and attacks. He can move after attacking, and attacking a city does not end his move. | strength 26, Movement 4. +1 Movement, +1 attack | `PROMOTION_KING_FRITIGERN` K | not recorded | live |
| BK-46 | Fritigern pillages for free. An improvement brings him more gold and HP. | +100% gold, +20 HP on top of the usual 25 | `ImprovementPillageGoldModifier`, `ImprovementPillageHeal` K | not recorded | live |
| BK-47 | **Theodoric** starts as a Swordsman. *Heir of Rome*: he learns a lasting tactic from each kind of unit he kills, in attack or defense, each once. See [the tactics](#theodorics-tactics). | strength 20, Movement 2 | `UnitPromotions_KillRewards` K | not recorded | live |
| BK-48 | Unique units teach Theodoric the tactic of the unit they replace. Armor and ships teach nothing. | – | `UnitPromotions_KillRewards` K | not recorded | live |
| BK-49 | **Arminius** starts as a Horseman. *Ambush at Teutoburg*: he is invisible in forest and jungle, sees invisible units, and ignores the movement cost of both. | strength 26, Movement 4 | `PROMOTION_KING_ARMINIUS` K | not recorded | live |
| BK-50 | The first attack of Arminius in a turn does extra damage if he attacks from forest or jungle. | +25 damage | `FirstAttackDamage` K | not recorded | live |
| BK-51 | **Rollo** starts as a Trireme. *Raiders of the Seine*: he has more HP. | strength 60, Movement 6. +50 HP on top of BK-27 | `PROMOTION_KING_ROLLO` K | not recorded | live |
| BK-52 | When Rollo pillages an improvement or attacks a city, he also pillages random improvements of that city. Each gives gold and HP. | up to 2, 25 HP each | `PillageExtraPlots`, `CityAttackPillagePlots` K | not recorded | live |
| BK-53 | **Alfred** starts as a Swordsman. *Burhs of Wessex*: he can shoot at neighbors with his full Combat Strength. | strength 20, Movement 2. Range 1 | `RangeChange`, `RangedStrengthFromCombatPercent` K | not recorded | live |
| BK-54 | Alfred builds a burh, a Citadel with a garrison that cannot move. It is ready at once, also on free or enemy land. | every 5 turns | `BUILD_KING_BURH`, `PROMOTION_KING_BURH_COOLDOWN` K | not recorded | live |
| BK-55 | The garrison of a burh costs extra gold. If it dies, the Citadel is gone. With Gunpowder it can become a real Citadel garrison. | strength 30 and 30 ranged, 4 gold per turn | `UNIT_BARBARIAN_KING_BURH` K | An earlier form of Super Power's Citadel | live |
| BK-56 | Outside its owner's borders a garrison loses HP. While Alfred stays in a burh or Citadel, its garrison heals. | -50 HP, +50 HP per turn | `GarrisonedFortHeal` K | Alfred makes up for the loss | live |
| BK-57 | **Genseric** starts as a Trireme. *Sack of Rome*: he has more HP. | strength 60, Movement 6. +50 HP on top of BK-27 | `PROMOTION_KING_GENSERIC` K | not recorded | live |
| BK-58 | A city that Genseric damages is besieged: it is in resistance and cannot heal. Another hit starts the time again and does not add to it. | 2 turns | `CityAttackSiegeTurns` K | not recorded | live |
| BK-59 | If Genseric's side takes a besieged city, all military units of its old owner nearby take damage, which can kill them. | 30 damage within 5 tiles | `SiegeCaptureDamage`, `SiegeCaptureRadius` K | not recorded | live |
| BK-60 | **Modu** starts as a Chariot Archer. *Whistling Arrows*: he is stronger, also at range, and faster. | strength 18, ranged 10, range 1, Movement 6 (the unit has 5). +30% on top of BK-26 | `CombatPercent`, `Moves` K | He was the weakest king | live |
| BK-61 | After every tile he moves, Modu shoots at a random enemy unit beside him, never at a city. This uses no attack, has no limit and gives no experience. | 50% of his ranged damage | `MoveShotDamagePercent` K | not recorded | live |

### Theodoric's tactics

These belong to BK-47. Each is a promotion `PROMOTION_KING_THEODORIC_...` in K.

| Killed unit | Tactic | Effect | Name ends in |
|---|---|---|---|
| Heavy or gunpowder infantry | Testudo | +25% defense against ranged attacks | `TESTUDO` |
| Spearmen, pikemen | Pike Wall | +50% against heavy cavalry | `PHALANX` |
| Heavy cavalry | Forced March | +1 Movement | `CAVALRY` |
| Chariot archers, light cavalry | Hit and Run | Can move after attacking | `SKIRMISH` |
| Archers and other land ranged units | Archery | Shoots at 1 tile with his full Combat Strength | `ARCHERY` |
| Siege weapons | Siegecraft | +50% against cities | `SIEGE` |
| Scouts, explorers | Pathfinding | +2 Sight | `SCOUT` |

## 5. Training

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-62 | A king's city trains only military units, and only those that camps could send out. | – | code | It is an army camp | live |
| BK-63 | Units of his cities need no resources. | – | code | not recorded | live |
| BK-64 | His cities train faster than normal cities. | +100% = twice as fast | `BARBARIAN_CITY_UNIT_PRODUCTION_MODIFIER` S | +200% was too strong | live |
| BK-65 | Every era after the first adds to BK-64. | +100% per era | `BARBARIAN_CITY_UNIT_PRODUCTION_MODIFIER_PER_ERA` S | Units cost more and more | live |
| BK-66 | His cities also get the discount on units that AI civilizations have on the level of the game. | See [Difficulty](#12-difficulty-and-human-players) | `AITrainPercent`, `AIPerEraModifier` SP | Kings keep up with the AI | live |
| BK-67 | At this many units, the king not counted, his cities start no new unit. A unit in training is still finished, so in normal games every held city can bring the tribe one unit above the limit. | 20 | `BARBARIAN_TRIBE_MAX_UNITS` S | A low limit wastes the faster training | live |
| BK-68 | Strong units are likelier: the weight of a unit is its strength squared. | – | code | not recorded | live |
| BK-69 | Kings on land train their own kind twice as often. Vercingetorix, Theodoric, Alfred: heavy infantry. Fritigern, Arminius: heavy cavalry. Modu: light cavalry. | 200% | `BarbarianKing_UnitClassWeights` S | not recorded | live |
| BK-70 | If the city is on the coast, some of the troops of a king on land are ships. | 25% | `BARBARIAN_TRIBE_SHIP_PERCENT_LAND` S | Ships stay at home, and more would use up the limit | live |
| BK-71 | Most of the troops of a king at sea are ships. | 75% | `BARBARIAN_TRIBE_SHIP_PERCENT_SEA` S | Land units stay at home, and more would use up the limit | live |
| BK-72 | No tribe ever gets a free unit: not for a city it holds, not for one it burns, not for pillaging. | 0, 0, 0 | `BARBARIAN_TRIBE_CITY_UNITS`, `BARBARIAN_TRIBE_BURNED_CITY_UNITS`, `BARBARIAN_TRIBE_PILLAGE_UNITS` S | Free units made barbarians too aggressive | live |
| BK-73 | Barbarians pay no upkeep for units. | 1 = on | `BARBARIAN_EMPIRE_RULES` S | not recorded | live |

## 6. How a tribe decides

Once per turn the king chooses: gather, raid or invade. "Free units" are those that are not needed as guards.

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-74 | These units stay at his own city. | 2 | `BARBARIAN_TRIBE_GUARDS` S | not recorded | live |
| BK-75 | Guards fight enemies this close to their city. | 5 | `BARBARIAN_TRIBE_GUARD_RANGE` S | not recorded | live |
| BK-76 | The king starts a campaign only at home, with enough HP, and while no enemy attacks his home. | 75% of his HP | `BARBARIAN_KING_HEALTH_PERCENT` S | not recorded | live |
| BK-77 | No campaign starts before the turn when barbarians may enter the land of civilizations. The game draws it at the start. | turn 1 to 15, on the two lowest levels 6 to 20 | `EarliestBarbarianReleaseTurn`, `AI_TACTICAL_BARBARIAN_RELEASE_VARIATION` SP | They could not enter the land | live |
| BK-78 | Between two campaigns the tribe rests. | 5 turns | `BARBARIAN_TRIBE_PAUSE_TURNS` S | not recorded | live |

**Raids**

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-79 | A tribe that cannot take a city yet raids the land around one if it has enough free units. | 5 | `BARBARIAN_RAID_MIN_UNITS` S | not recorded | live |
| BK-80 | A raid goes this far. Ships raid as far as they invade. | 12, ships 20 | `BARBARIAN_RAID_RANGE` S | not recorded | live |
| BK-81 | The land around a city that raiders plunder, and whose defenders they count, reaches this far. | 3 | `BARBARIAN_RAID_DEFENSE_RANGE` S | not recorded | live |
| BK-82 | A raid ends after some turns, or earlier when nothing is left to pillage. | 10 turns | `BARBARIAN_RAID_TURNS` S | not recorded | live |
| BK-83 | A raid ends when the raiders have lost this part of their strength. | 50% | `BARBARIAN_RAID_LOSS_PERCENT` S | not recorded | live |
| BK-84 | A raid becomes an invasion as soon as the tribe is strong enough for BK-85. | – | code | not recorded | live |

**Invasions**

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-85 | A tribe invades with enough free units if it expects to take a city soon. | 8 units, 8 turns | `BARBARIAN_INVASION_MIN_UNITS`, `BARBARIAN_INVASION_SIEGE_TURNS` S | The 8 turns are the same on every speed, because units do not move slower on slower speeds | live |
| BK-86 | The target is this close to a city of the tribe, or to the king while he is out. | 20 | `BARBARIAN_INVASION_RANGE` S | not recorded | live |
| BK-87 | If no target is that close, the tribe looks further, but only at civilizations and city-states that no other tribe of its kind (land or sea) is after. | 40, 0 = stays at home | `BARBARIAN_INVASION_FAR_RANGE` S | Tribes do not all go after the same one | live |
| BK-88 | The tribe chooses the city that falls soonest, the march included. | – | code | not recorded | live |
| BK-89 | Tribes prefer city-states, for raids and invasions. One that takes 9 turns counts like a civilization's city that takes 6. | 150% | `BARBARIAN_INVASION_MINOR_PERCENT` S | not recorded | live |
| BK-90 | A tribe first looks for a city that no closer king is after. If there is none, tribes may share a target. Land and sea count separately. | 2 tribes per city | `BARBARIAN_INVASION_TRIBES_PER_CITY` S | They should rather help than stay at home | live |
| BK-91 | After a city falls, the invasion goes on with the next one of the same civilization. | – | code | An invasion does not stop halfway | live |
| BK-92 | An invasion goes on for this long, counted again from each city it takes. Losses or an attack on its home do not call it back. | at least 20 turns | `BARBARIAN_INVASION_COMMIT_TURNS` S | An invasion does not stop halfway | live |
| BK-93 | An invasion ends early only with too few units, when the king is beaten, or when no target is left. | fewer than 3 units | `BARBARIAN_INVASION_RETREAT_UNITS` S | not recorded | live |
| BK-94 | New troops follow the army in groups. | 3 | `BARBARIAN_INVASION_REINFORCEMENTS` S | not recorded | live |
| BK-95 | Kings at sea lead only their ships to war, against cities on the coast. Their land units stay as guards. | – | code | not recorded | live |
| BK-96 | Kings on land cross the sea only when no target is left on their landmass and barbarians can embark. | – | code | not recorded | live |

## 7. Sieges

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-97 | The army meets at this distance from the city. | 4 | `BARBARIAN_TRIBE_MEETING_DISTANCE` S | not recorded | live |
| BK-98 | It waits for latecomers once the king or enough units are there. Enough is half of them, but never more than 8 in an invasion or 5 in a raid. | at most 3 turns | `BARBARIAN_TRIBE_MEETING_TURNS` S | Who has not come by then is stuck behind others | live |
| BK-99 | The army marches together. Nobody runs far ahead. | at most 4 tiles | code | So that they arrive together | live |
| BK-100 | The tribe storms the city together once its blows are enough to take it. Before that it strikes only where it is safe. | 110% of what the city has left | code | Some units do less damage than expected | live |
| BK-101 | Whoever has a place beside the city takes it first. Only the others plunder. | – | code | not recorded | live |
| BK-102 | A siege that takes too long is given up for another city. | 16 turns, twice BK-85 | `BARBARIAN_INVASION_SIEGE_TURNS` S | The turns are the same on every speed, because units do not move slower on slower speeds | live |
| BK-103 | Land units of a tribe, and kings on land, are stronger against cities. The bonus grows with every difficulty level. | +10% per level: Settler +10%, Deity +80% | `BarbarianTribeCityAttackChange` S | It rises smoothly and fits mods with more levels. Steeper steps were too strong | live |
| BK-104 | There is no bonus on top of BK-103. | 0% | `BARBARIAN_TRIBE_CITY_ATTACK_MODIFIER` S | Kings were too strong against cities | live |
| BK-105 | Ships and kings at sea have nothing of BK-103. | 0% | `BARBARIAN_TRIBE_CITY_ATTACK_SHIP_PERCENT` S | Ships start much stronger | live |
| BK-106 | Only units of a tribe can take a city, other barbarians cannot. | – | code | not recorded | live |

## 8. Healing and retreat

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-107 | Units of a tribe heal in and beside a city of the tribe. | 10 HP per turn | `BARBARIAN_KING_CITY_HEAL` S | not recorded | live |
| BK-108 | Units of a tribe heal beside their king, also abroad. | 10 HP per turn | `BARBARIAN_KING_TROOP_HEAL` S | not recorded | live |
| BK-109 | Units of a tribe heal nowhere else, except by pillaging. | – | code | not recorded | live |
| BK-110 | A wild king heals everywhere. | 10 HP per turn | `BARBARIAN_KING_TROOP_HEAL` S | not recorded | live |
| BK-111 | Wounded units leave the front, and come back when they are better. | below 35%, back at 70% | `BARBARIAN_TRIBE_RETREAT_PERCENT`, `BARBARIAN_TRIBE_RETURN_PERCENT` S | not recorded | live |
| BK-112 | The king leaves the front later, and comes back later. | below 50%, back at 75% | `BARBARIAN_KING_RETREAT_PERCENT`, `BARBARIAN_KING_HEALTH_PERCENT` S | not recorded | live |

## 9. Pillaging

Raging games add to this, see [Raging Barbarians](#11-raging-barbarians).

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-113 | Pillaging an improvement heals the unit, as for everybody. A trade route does not. | 25 HP | `PILLAGE_HEAL_AMOUNT` SP | not recorded | live |
| BK-114 | Pillaging an improvement or trade route brings the unit in training in the king's own city closer. | 30% of its cost | `BARBARIAN_TRIBE_PILLAGE_TRAINING_PERCENT` S | It replaces free units. A small bonus for pillaging is fine | live |
| BK-115 | BK-114 works only for the first pillaging of a turn and once for each unit. It never goes past the cost and helps nothing but units. | – | code | not recorded | live |
| BK-116 | If the city trains nobody, BK-114 waits for the next unit. | – | code | So that it does not help the tribe over its limit | live |
| BK-117 | Ships of a tribe can pillage. Ships of camps cannot. | – | code | not recorded | live |

## 10. Burned and held cities

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-118 | In normal games a tribe burns the cities it takes. | – | `BARBARIAN_TRIBE_RAGING_KEEPS_CITIES` S | not recorded | live |
| BK-119 | Each burned city makes the whole tribe stronger for good, also units it trains later. | +10% strength, +10 HP, at most 5 times | `BARBARIAN_TRIBE_BURN_STRENGTH`, `BARBARIAN_TRIBE_BURN_HIT_POINTS`, `BARBARIAN_TRIBE_BURN_MAX_LEVEL` S | It was twice as much, and the snowball was too strong | live |
| BK-120 | A king who changes sides loses BK-119. | – | code | not recorded | live |
| BK-121 | Cities that the game does not allow to burn are held: original capitals, holy cities, capitals of city-states. | – | code | They cannot be razed | live |
| BK-122 | A held city has no resistance and trains troops for the tribe. | – | code | In resistance it would train nobody | live |
| BK-123 | A held city also gets Walls, Barracks and an Armory. | – | `BarbarianCity_FreeBuildings` K | not recorded | live |
| BK-124 | While a tribe holds the original capital of a civilization, it is stronger against that civilization. | +25% | `BARBARIAN_TRIBE_CAPITAL_MODIFIER` S | not recorded | live |
| BK-125 | While BK-124 holds, the tribe does not rest between campaigns. | – | code | not recorded | live |
| BK-126 | Whoever frees the capital of a city-state can give it back. | – | code | not recorded | live |
| BK-127 | Capitals that barbarians hold still count for the conquest victory. | 1 = on | `BARBARIAN_EMPIRE_RULES` S | not recorded | live |
| BK-128 | Guards stay at a held city only if enough troops are near. The army gives up units only while it has more than 4. | up to 2, in Raging games 1, from units within 3 tiles | `BARBARIAN_TRIBE_GUARDS`, `BARBARIAN_TRIBE_HELD_GUARDS`, `BARBARIAN_RAID_DEFENSE_RANGE` S | not recorded | live |

## 11. Raging Barbarians

This is an option when you start a game. Everything else in this file stays the same with it.

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-129 | Camps start earlier and send out units faster, as in the original game. | first units from turn 2 instead of 5, half the wait | code | not recorded | live |
| BK-130 | The option gives nobody a bonus against barbarians. | 0% (original 25%) | `BARBARIAN_RAGING_COMBAT_MODIFIER` S | It also weakened kings and their tribes | live |
| BK-131 | A tribe keeps every city it takes. | 1 = on | `BARBARIAN_TRIBE_RAGING_KEEPS_CITIES` S | Kings build empires, and the victor wins a bigger prize | live |
| BK-132 | The bonus of BK-119 comes from held cities. His own city does not count. It shrinks when he loses one, but no unit dies from that. | +10% strength, +10 HP each, at most 5 | as BK-119 | not recorded | live |
| BK-133 | All his cities share the limit of BK-67. Units in training in his other cities count. | – | code | Together they would overshoot the limit | live |
| BK-134 | Every pillaging of an improvement or trade route heals the unit and its tribe nearby. | 30 HP in total, 5 HP for others within 2 tiles | `BARBARIAN_TRIBE_PLUNDER_HEAL`, `BARBARIAN_TRIBE_PLUNDER_TROOP_HEAL`, `BARBARIAN_TRIBE_PLUNDER_HEAL_RANGE` S | not recorded | live |
| BK-135 | In Raging games BK-114 brings a whole unit. It is ready on the next turn of the city. | 100% | `BARBARIAN_TRIBE_RAGING_PILLAGE_TRAINING_PERCENT` S | not recorded | live |
| BK-136 | The first pillaging of a turn repairs or improves a tile of one of his cities, his own first. If none is left, the city claims a free tile. | 1 = on | `BARBARIAN_TRIBE_RAGING_PLUNDER` S | The owner's idea: plunder builds up his empire | live |
| BK-137 | The new improvement is of the kind they pillaged, if it fits. Otherwise it gives Food or Production. | 1 = on | `BARBARIAN_TRIBE_PLUNDER_SAME_IMPROVEMENT` S | not recorded | live |
| BK-138 | The first pillaging of a turn also adds the cheapest building from a list that a city of his can build: Fish Farm, Granary, Watermill, Cistern, Stone Works, Grain Mill, Lighthouse, Workshop, Windmill, Sawmill, Grain Depot. | 1 building | `BarbarianCity_PlunderBuildings` K | These are the Food and Production buildings that Super Power lets barbarians have | live |
| BK-139 | BK-136 and BK-138 also work when the tribe is at its limit. | – | code | not recorded | live |

## 12. Difficulty and human players

| Level | Cost of units for a king's city | Units of a tribe | Bonus against cities | Against cities of humans |
|---|---|---|---|---|
| Settler | 100% | 20 | +10% | +10% |
| Chieftain | 100% | 20 | +20% | +20% |
| Warlord | 100%, 1% less per era | 20 | +30% | +30% |
| Prince | 100%, 2% less per era | 20 | +40% | +40% |
| King | 100%, 5% less per era | 20 | +50% | +40% |
| Emperor | 75%, 7% less per era | 25 | +60% | +40% |
| Immortal | 66%, 9% less per era | 30 | +70% | +40% |
| Deity | 66%, 10% less per era | 40 | +80% | +40% |

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-140 | Tribes have more units on the three highest levels. | Emperor +5, Immortal +10, Deity +20 | `BarbarianTribeMaxUnitsChange` S | Civilizations are stronger there | live |
| BK-141 | Against the city of a human player, BK-103 is never more than on Prince. | +40% | `BARBARIAN_TRIBE_CITY_ATTACK_HUMAN_LEVEL` S | The AI has bonuses on high levels that make up for it. Humans have none | live |
| BK-142 | City-states meet the full bonus. | – | code | not recorded | live |
| BK-143 | For BK-141 it counts who controls the civilization at that moment. If the AI plays for a human, the full bonus applies. | – | code | not recorded | live |
| BK-144 | Levels above Deity from other mods: +10% more per level against cities, and tribes as large as on Deity. | ninth level +90%, tenth +100% | `BarbarianKing_CountLevels`, `BarbarianKing_NewLevel` S | Some mods add levels 9 and 10 | live |

## 13. Defeating a king

"His cities" with Raging Barbarians means all of them.

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-145 | A civilization, human or AI, that beats the king in battle gets him and his own city. | – | code | He is a danger and a prize | live |
| BK-146 | A civilization that takes his own city gets the king as well. | – | code | He is a danger and a prize | live |
| BK-147 | In normal games the other cities of his tribe stay barbarian. | – | code | not recorded | live |
| BK-188 | In normal games, too, whoever beats the king or takes his own city gets the original capitals of civilizations that his tribe holds. Once built, this replaces BK-147 for these cities. | – | not built | not recorded | decided |
| BK-148 | In Raging games the victor gets all his cities. Taking a held city brings only that city. | – | code | The whole empire is the prize | live |
| BK-149 | The cities come as conquests: resistance, loss of population and unhappiness. | – | code | not recorded | live |
| BK-150 | In Raging games the buildings of BK-138 stay in the cities that the victor gets. | – | code | not recorded | live |
| BK-151 | If a city-state beats the king, he is gone and his cities stay barbarian. | – | code | Only a civilization can hold a king | live |
| BK-152 | He appears near the place where he was beaten, on a safe tile if there is one. Otherwise near the closest city of the victor. | within 5 tiles | code | not recorded | live |
| BK-153 | He joins with half his HP and can act on the next turn. | – | code | not recorded | live |
| BK-154 | He keeps strength, Movement, level, experience, promotions and his way into the ocean. | – | code | not recorded | live |
| BK-155 | His upgrades cost as much as those of an ordinary unit, and he keeps his name. | – | code | not recorded | live |
| BK-156 | The rest of his tribe become ordinary barbarians. | – | code | not recorded | live |
| BK-157 | A barbarian city without a king trains guards for itself, until enough barbarians are near. | 4 within 3 tiles, twice BK-74 | `BARBARIAN_TRIBE_GUARDS` S | not recorded | live |
| BK-158 | If his own city is destroyed and not taken, his oldest held city becomes his own. Without one the tribe ends, and he stays as an ordinary barbarian. | – | code | not recorded | live |
| BK-159 | Taking a barbarian city costs no warmonger penalty. | – | code | Barbarians are not a civilization | live |

## 14. AI civilizations against kings

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-160 | AI civilizations plan sieges of cities that kings hold. | 1 = on | `BARBARIAN_SIEGES` S | Otherwise they attack only what they happen to see | live |
| BK-161 | They go only over land. | 0 = no landings | `BARBARIAN_SIEGE_BY_SEA` S | Landings almost never took a city | live |
| BK-162 | The target is this close to one of their cities. | 20 | `BARBARIAN_SIEGE_RANGE` S | not recorded | live |
| BK-163 | They only know the cities they have found, and judge them by what they see. | – | code | The AI should not cheat | live |
| BK-164 | They go when their army is strong enough, and turn back when it is too weak. | 150%, back below 75% of the defense | `BARBARIAN_SIEGE_STRENGTH_PERCENT`, `BARBARIAN_SIEGE_RETREAT_PERCENT` S | not recorded | live |
| BK-165 | An army that has not reached the city in time goes home. | 30 turns | `BARBARIAN_SIEGE_MAX_TURNS` S | not recorded | live |
| BK-166 | A king's own city is worth more to them than an ordinary one. | 200% | `BARBARIAN_SIEGE_KING_PERCENT` S | It brings the king | live |
| BK-167 | In Raging games every other city of his that they know adds to that. | +100% each | `BARBARIAN_SIEGE_EMPIRE_PERCENT` S | The victor gets them all | live |
| BK-168 | A king's city close to them is a threat and worth more. | 150% within 8 tiles | `BARBARIAN_SIEGE_THREAT_PERCENT`, `BARBARIAN_SIEGE_THREAT_RANGE` S | not recorded | live |
| BK-169 | Each AI does one siege at a time. The guards of its cities and its home defense stay. | – | code | not recorded | live |
| BK-170 | A siege is called off when their home is in danger or a war goes badly. | – | code | not recorded | live |

## 15. Messages

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-171 | When a king rises, every civilization that has explored the place hears of it. | – | code | not recorded | live |
| BK-172 | When a tribe burns or holds a city, every civilization that has explored the place hears of it. The one that lost the city always does. | – | code | not recorded | live |
| BK-173 | You are warned when a tribe sets out for your city or turns to another one of yours. | raids and invasions | code | not recorded | live |
| BK-174 | You are warned when a tribe sets out for a city-state that is your ally. | raids and invasions | code | not recorded | live |
| BK-175 | The victor is told when a king joins, with the name of his own city and the number of other cities that come with him. | – | code | not recorded | live |
| BK-176 | The messages name no numbers that a setting can change. | – | texts | They would be wrong after a change | live |
| BK-177 | The Civilopedia has six articles about kings, and a page for each king in the Ancient Era. Their numbers are the defaults. | – | `Concepts` K, texts | The texts of the game cannot follow the settings | live |

## 16. Players without BK

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-178 | The rows in the table of kings are the switch. Without them there are no kings, no tribes and no rules for them. | – | `BarbarianKings` K | The DLL serves everybody, also without BK | live |
| BK-179 | Without BK the DLL changes only two things: where camps appear, and bug fixes. | – | code | Nothing else may change for these players | live |
| BK-180 | Every new rule for barbarians in the DLL is off by default, behind a switch or a value in the database. | – | `NewTableChanges.sql` D | Same as above | live |
| BK-181 | In games with kings barbarians may own cities: they choose no pantheon or ideology, are not killed with their last city, and may enter their own land early. | 1 = on, and always on with kings | `BARBARIAN_EMPIRE_RULES` S | Games without kings must not change | live |

## 17. The look of the kings

| No. | Rule | Default | Setting | Why | Status |
|---|---|---|---|---|---|
| BK-182 | The names of kings are red, with the barbarian icon before them. | – | `Text_*.xml` | The game has no icon for barbarians, this one is the closest | live |
| BK-183 | All art looks like the original Civilization V. | – | `Art` | The owner's choice | live |
| BK-184 | Only kings and the burh get new art, not normal units. | – | `Art` | Normal units need none | live |
| BK-185 | Every king has his own model, portrait, flag and ability icon. | – | K, `Art` | not recorded | live |
| BK-186 | A king on land is a little larger than his guards, stands at their head and falls last. | size 1.14 to 1.24 | `Size`, `Guards` K | not recorded | live |
| BK-187 | Fritigern is 弗里提根 in Chinese. | – | `Text_zh_*.xml` | The owner's choice | live |

## 18. Turned down

The owner said no to these. Do not bring them back.

| Idea | Reason |
|---|---|
| Tribes capture units that they kill, in any form | Built once and removed. Reason not recorded |
| Free units for pillaging, burned cities or captured cities | Barbarians became too aggressive |
| A limit on the damage of one attack against a city | If kings are too strong, lower the bonus itself. No extra rule on top |
| Deals or alliances with kings, or paying a king to attack somebody | Needs a new screen, and is risky |
| A king who joins your war against a stronger civilization | Not recorded |
| All kings attack the same civilization together | Not recorded |
| The troops of a fallen king join the next king | Not recorded |
| 8 tiles distance for new kings on Huge maps | Too far, hardly any land king came |
| Very steep bonuses against cities on high levels, such as +400% on Deity | Far too strong. Numbers should rise smoothly |
| A promised comeback for players who do not defend themselves | What a king does should depend on your defense |
| New art for normal units | Not needed |
| Yellow names for kings | Yellow is for Super Power's elite units |
| Portraits that show only the head | The original style shows more of the figure and the weapons |

## 19. Known limits

**What may look odd in a game**

- 6 tiles do not promise a king on land on every landmass. On small maps the distance costs kings: about a third fewer on Duel, a quarter on Tiny, 40% on Small.
- How many kings came by turn 40 in AI games on Emperor: Duel 2.2, Tiny 4.0, Small 4.2, Standard 7.6, Large 6.8, Huge 8.0.
- The king heals 10 HP per turn everywhere, also in the middle of a siege.
- The combat preview does not explain the bonuses of a tribe.
- In normal games the other cities of a beaten king stay barbarian. They may stay so for long.
- In normal games a tribe can be above its limit, by one unit for every city it holds (BK-67).
- The turns of a siege do not follow the game speed, but the rest and the length of raids and invasions do (BK-10).
- AI civilizations do not sail against kings, so a king on an island is safe from them.
- AI sieges start late, in tests around turn 65.
- The texts in the game name the default numbers. They do not change when somebody edits the settings.
- If you save in the middle of the barbarians' turn, tribes plan again after loading.
- Saves from the new DLL do not load in a DLL from before the kings. Saves from before Super Power's vassal and province update do not load in the new one.

**What was never tested**

- Real multiplayer, hot seat and players who drop out. The mod does not say that it supports multiplayer. Combat that is shown on the map may run out of step there, Quick Combat is safer.
- The real screen with the newest rules, including combat preview and tooltips.
- The 32-bit DLL and the 64-bit DLL for Intel and AMD: never run with the newest rules.
- Long AI games to turn 100 with the newest numbers. So the target of 1 or 2 destroyed civilizations on Deity is not confirmed for them.
- The newest DLL with the full test scenes of kings, tribes and sieges. In the version before, 5 of 37 king scenes failed (1 ability, 4 sieges) and 2 of 40 tribe scenes did not finish. The same happened without the newest rules.
- Older saves beyond a few, and the speed of large late games.

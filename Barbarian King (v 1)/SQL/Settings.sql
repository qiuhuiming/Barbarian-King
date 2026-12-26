-- ==================== Settings ====================
-- How many barbarians there are and when kings appear. Every number can be changed on its own.
-- The texts of the game and the Civilopedia name the numbers as they are here, and do not change with them.

-- More camps. One camp for so many land tiles that no civilization can see: half of Super Power's number.
UPDATE Worlds SET FogTilesPerBarbarianCamp = FogTilesPerBarbarianCamp / 2;
-- Tiles between two camps (Super Power: 7)
UPDATE Defines SET Value = 4 WHERE Name = 'BARBARIAN_CAMP_MINIMUM_DISTANCE_ANOTHER_CAMP';
-- While camps are missing, a new one appears in 3 of 4 turns (Super Power: 2, which means 1 of 2 turns)
UPDATE Defines SET Value = 4 WHERE Name = 'BARBARIAN_CAMP_ODDS_OF_NEW_CAMP_SPAWNING';

-- More units. Each camp waits half as long between two units.
UPDATE GameSpeeds SET BarbPercent = BarbPercent / 2;

-- Kings. The first turn with a king and his city, and the chance in percent that a camp becomes one, per camp and turn.
-- Every camp tries on its own, so several kings rise early: about 4 of 8 by turn 20 and 7 or 8 by turn 40 on a Standard map with city-states.
-- These are for Standard speed. Other speeds change them like the cost of buildings (GameSpeeds.ConstructPercent).
UPDATE Defines SET Value = 5 WHERE Name = 'BARBARIAN_CITY_START_TURN';
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_CITY_CHANCE_PERCENT';
-- How far from civilizations kings rise, one number for each map size. A camp can only become a king's city if it is at least this many
-- tiles away from every city of a civilization, human or computer. City-states do not count. 0 = no distance, he can rise anywhere.
-- It matters only when he rises: nothing happens if somebody settles closer to him later. A bigger number also means fewer kings.
-- Map sizes of other mods have the number of the next smaller size here.
UPDATE Worlds SET BarbarianKingCityDistance = 6 WHERE Type = 'WORLDSIZE_DUEL';
UPDATE Worlds SET BarbarianKingCityDistance = 6 WHERE Type = 'WORLDSIZE_TINY';
UPDATE Worlds SET BarbarianKingCityDistance = 6 WHERE Type = 'WORLDSIZE_SMALL';
UPDATE Worlds SET BarbarianKingCityDistance = 6 WHERE Type = 'WORLDSIZE_STANDARD';
UPDATE Worlds SET BarbarianKingCityDistance = 6 WHERE Type = 'WORLDSIZE_LARGE';
UPDATE Worlds SET BarbarianKingCityDistance = 6 WHERE Type = 'WORLDSIZE_HUGE';
-- The population that his city starts with. The DLL's own number is 3, too.
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_CITY_POPULATION';
-- His city trains troops this much faster, in percent: 100 = twice as fast. The DLL's own number is 200.
UPDATE Defines SET Value = 100 WHERE Name = 'BARBARIAN_CITY_UNIT_PRODUCTION_MODIFIER';
-- So much more in every era after the first, on all levels, because units cost more and more. 0 = the bonus above is all there is.
UPDATE Defines SET Value = 100 WHERE Name = 'BARBARIAN_CITY_UNIT_PRODUCTION_MODIFIER_PER_ERA';
-- On top of this his city has the discount that computer players have on units on the difficulty level of the game (AITrainPercent and
-- AIPerEraModifier in HandicapInfos): next to none up to King in early eras, and a third to a half off on Deity.
-- It stops while his tribe has this many units, wherever they are. A low number wastes the faster training.
UPDATE Defines SET Value = 20 WHERE Name = 'BARBARIAN_TRIBE_MAX_UNITS';

-- The fight against barbarians. Computer players have +60% against them in Super Power, on every difficulty, which makes even kings
-- harmless. They have no bonus here. Human players keep theirs on the two lowest levels (HandicapInfos.BarbarianBonus).
UPDATE HandicapInfos SET AIBarbarianBonus = 0;
-- With the game option Raging Barbarians all units have +25% against barbarians in the original game, which would also weaken kings and
-- their tribes. Not here: the option makes camps start earlier and send out units faster, and kings build empires (see Tribes below).
UPDATE Defines SET Value = 0 WHERE Name = 'BARBARIAN_RAGING_COMBAT_MODIFIER';

-- ==================== Tribes ====================
-- The units that a king's city trains are his tribe, and follow nobody but him. Camps and their units have no part in it.
-- Turns are for Standard speed, as above. Only the turns of sieges are the same on every speed (BARBARIAN_INVASION_SIEGE_TURNS and
-- BARBARIAN_SIEGE_MAX_TURNS), because units do not move slower on slower speeds. Distances are in tiles.

-- Strength. Combat Strength in percent when the tribe attacks a city. Unlike other barbarians it can take one.
-- The difficulty level adds to this number, see below: from 10 in total on Settler to 80 on Deity,
-- and to no more than 40 against the cities of human players.
UPDATE Defines SET Value = 0 WHERE Name = 'BARBARIAN_TRIBE_CITY_ATTACK_MODIFIER';
-- Its ships and kings at sea get so many percent of all that: 0 = nothing on any level, 100 = as much as land units. City bonuses that
-- belong to a unit itself, like those of promotions, stay.
UPDATE Defines SET Value = 0 WHERE Name = 'BARBARIAN_TRIBE_CITY_ATTACK_SHIP_PERCENT';
-- On the three highest levels the civilizations are stronger, and the tribes have more units: so many on top of BARBARIAN_TRIBE_MAX_UNITS.
UPDATE HandicapInfos SET BarbarianTribeMaxUnitsChange = 5 WHERE Type = 'HANDICAP_EMPEROR';
UPDATE HandicapInfos SET BarbarianTribeMaxUnitsChange = 10 WHERE Type = 'HANDICAP_IMMORTAL';
UPDATE HandicapInfos SET BarbarianTribeMaxUnitsChange = 20 WHERE Type = 'HANDICAP_DEITY';
-- Every level adds 10 to the Combat Strength against cities: 10 on Settler, the first, and 80 on Deity, the eighth. Other mods may add
-- levels above Deity: the ninth adds 90 and so on, and their tribes are as large as on Deity. Levels are counted in the order of
-- their IDs, without HANDICAP_AI_DEFAULT, which is no level that anybody plays. The triggers count again whenever a level is added
-- or moved, so it does not matter which mod loads first.
CREATE TRIGGER IF NOT EXISTS BarbarianKing_CountLevels
AFTER UPDATE OF ID, Type ON HandicapInfos
BEGIN
	UPDATE HandicapInfos SET BarbarianTribeCityAttackChange =
		10 * -- PERCENT PER LEVEL, the one number to change: 10 means 10 to 80, and 15 would mean 15 to 120
		(SELECT COUNT(*) FROM HandicapInfos AS Lower WHERE Lower.ID <= HandicapInfos.ID AND Lower.Type != 'HANDICAP_AI_DEFAULT')
	WHERE Type != 'HANDICAP_AI_DEFAULT';
	UPDATE HandicapInfos SET BarbarianTribeMaxUnitsChange =
		(SELECT Deity.BarbarianTribeMaxUnitsChange FROM HandicapInfos AS Deity WHERE Deity.Type = 'HANDICAP_DEITY')
	WHERE Type != 'HANDICAP_AI_DEFAULT' AND ID > (SELECT Deity.ID FROM HandicapInfos AS Deity WHERE Deity.Type = 'HANDICAP_DEITY');
END;
CREATE TRIGGER IF NOT EXISTS BarbarianKing_NewLevel
AFTER INSERT ON HandicapInfos
BEGIN
	UPDATE HandicapInfos SET ID = ID WHERE ID = NEW.ID;
END;
-- Count the levels that are there now: this changes nothing itself, but starts the first trigger.
UPDATE HandicapInfos SET ID = ID WHERE Type = 'HANDICAP_DEITY';
-- Computer players have bonuses of their own on higher levels that make up for this, and human players have none. So against a city of a
-- human player the level adds no more than this one does, 40 on Prince: 10 to 40 up to Prince, and 40 on every level above it. Cities of
-- computer players and city-states meet the full number. Any level can stand here by its Type. Without this statement all cities are treated alike.
INSERT OR REPLACE INTO PostDefines(Name, "Key", "Table") VALUES('BARBARIAN_TRIBE_CITY_ATTACK_HUMAN_LEVEL', 'HANDICAP_PRINCE', 'HandicapInfos');
-- It burns the cities that it takes. Each makes all its units stronger for good, also those that it trains later: Combat Strength in
-- percent and HP. After so many cities there is no more to gain.
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_TRIBE_BURN_STRENGTH';
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_TRIBE_BURN_HIT_POINTS';
UPDATE Defines SET Value = 5 WHERE Name = 'BARBARIAN_TRIBE_BURN_MAX_LEVEL';
-- With the game option Raging Barbarians it keeps every city that it takes instead, and trains troops there (0 = it burns them in every
-- game). The three numbers above then count the cities that it holds, without the king's own, and the bonus shrinks when it loses one.
-- Whoever defeats the king or takes his own city gets all of them.
UPDATE Defines SET Value = 1 WHERE Name = 'BARBARIAN_TRIBE_RAGING_KEEPS_CITIES';
-- It holds the original capital of a civilization and trains troops there as well. Combat Strength in percent against its founder meanwhile.
UPDATE Defines SET Value = 25 WHERE Name = 'BARBARIAN_TRIBE_CAPITAL_MODIFIER';
-- No free units: not for a city that it takes and holds, not for one that it burns, and not for the first improvement or trade route that it
-- pillages in a turn. With a higher number so many would appear in the king's own city each time.
UPDATE Defines SET Value = 0 WHERE Name = 'BARBARIAN_TRIBE_CITY_UNITS';
UPDATE Defines SET Value = 0 WHERE Name = 'BARBARIAN_TRIBE_BURNED_CITY_UNITS';
UPDATE Defines SET Value = 0 WHERE Name = 'BARBARIAN_TRIBE_PILLAGE_UNITS';
-- But the first improvement or trade route that it pillages in a turn brings the unit that the king's own city is training closer by
-- this percentage of its cost (0 = never, 100 = it is ready on the city's next turn). That works once for every unit. If the city trains
-- nobody, because the tribe has all its units, the next one gets it. The second number is for games with Raging Barbarians.
UPDATE Defines SET Value = 30 WHERE Name = 'BARBARIAN_TRIBE_PILLAGE_TRAINING_PERCENT';
UPDATE Defines SET Value = 100 WHERE Name = 'BARBARIAN_TRIBE_RAGING_PILLAGE_TRAINING_PERCENT';
-- With the game option Raging Barbarians plunder also heals the tribe and builds up its king's cities, his own first (0 = never). The first
-- plunder of a turn repairs or improves a tile and adds a building for Food or Production (the list is in BarbarianKings.sql), even if
-- the tribe is at its limit. When no tile is left to improve, the city claims one that nobody owns instead. Whoever
-- defeats the king or takes his first city gets his cities with all the buildings of that list.
UPDATE Defines SET Value = 1 WHERE Name = 'BARBARIAN_TRIBE_RAGING_PLUNDER';
-- Every plunder heals: so many HP for the unit that plunders (25 is what every unit gets for an improvement, and the least that works
-- here), so many for each other unit of its tribe (0 = none), and how many tiles away those may be. What a king's own ability heals comes on top.
UPDATE Defines SET Value = 30 WHERE Name = 'BARBARIAN_TRIBE_PLUNDER_HEAL';
UPDATE Defines SET Value = 5 WHERE Name = 'BARBARIAN_TRIBE_PLUNDER_TROOP_HEAL';
UPDATE Defines SET Value = 2 WHERE Name = 'BARBARIAN_TRIBE_PLUNDER_HEAL_RANGE';
-- The new improvement is of the kind that they pillaged, if that fits a tile of the city. 0 = always a random one that
-- gives Food or Production.
UPDATE Defines SET Value = 1 WHERE Name = 'BARBARIAN_TRIBE_PLUNDER_SAME_IMPROVEMENT';

-- Ships. So many percent of the troops are ships if the king's city is on the coast: kings on land, and the two kings at sea.
-- At sea only the ships go on campaigns, and the land units stay at home as guards.
UPDATE Defines SET Value = 25 WHERE Name = 'BARBARIAN_TRIBE_SHIP_PERCENT_LAND';
UPDATE Defines SET Value = 75 WHERE Name = 'BARBARIAN_TRIBE_SHIP_PERCENT_SEA';

-- Their kind. A king's cities train units of his own kind twice as often: so many percent of the usual chance for each unit class
-- (100 = as usual, 0 = never). Strong units are likelier anyway, so every tribe still has much heavy cavalry. The choice between
-- ships and land units comes first, so this only changes which land units they are, and the kings at sea need nothing.
-- Heavy infantry: Vercingetorix, Theodoric and Alfred
INSERT INTO BarbarianKing_UnitClassWeights(KingType, UnitClassType, Percent)
SELECT 'BARBARIAN_KING_' || k.King, c.Type, 200 FROM UnitClasses c, (SELECT 'VERCINGETORIX' AS King UNION SELECT 'THEODORIC' UNION SELECT 'ALFRED') k
WHERE c.Type IN ('UNITCLASS_SWORDSMAN', 'UNITCLASS_LONGSWORDSMAN', 'UNITCLASS_MUSKETMAN', 'UNITCLASS_RIFLEMAN', 'UNITCLASS_GREAT_WAR_INFANTRY', 'UNITCLASS_INFANTRY');
-- Heavy cavalry: Fritigern and Arminius
INSERT INTO BarbarianKing_UnitClassWeights(KingType, UnitClassType, Percent)
SELECT 'BARBARIAN_KING_' || k.King, c.Type, 200 FROM UnitClasses c, (SELECT 'FRITIGERN' AS King UNION SELECT 'ARMINIUS') k
WHERE c.Type IN ('UNITCLASS_HORSEMAN', 'UNITCLASS_KNIGHT', 'UNITCLASS_LANCER');
-- Light cavalry, from the chariot archers on: Modu. Barbarians have their axman in the first class of this line.
INSERT INTO BarbarianKing_UnitClassWeights(KingType, UnitClassType, Percent)
SELECT 'BARBARIAN_KING_MODU', c.Type, 200 FROM UnitClasses c
WHERE c.Type IN ('UNITCLASS_CHARIOT_ARCHER', 'UNITCLASS_MEDIEVAL_CHARIOT', 'UNITCLASS_BOMBARD', 'UNITCLASS_CAVALRY');

-- Home. So many units always stay by the king's own city, and up to so many by a city that the tribe holds, if enough troops are near.
-- They fight enemies within the second distance of it.
UPDATE Defines SET Value = 2 WHERE Name = 'BARBARIAN_TRIBE_GUARDS';
UPDATE Defines SET Value = 5 WHERE Name = 'BARBARIAN_TRIBE_GUARD_RANGE';
-- If it keeps the cities that it takes (Raging Barbarians), up to so many stay by each of those. BARBARIAN_TRIBE_GUARDS is for the king's own city.
UPDATE Defines SET Value = 1 WHERE Name = 'BARBARIAN_TRIBE_HELD_GUARDS';
-- While the king is at home he fights enemies this close to his city.
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_KING_LEASH';

-- Healing. HP that the tribe's units regain each turn in or next to one of its cities, and next to the king. They heal nowhere else.
-- The king himself regains the second number everywhere.
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_KING_CITY_HEAL';
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_KING_TROOP_HEAL';
-- Wounded units leave the front at this percentage of their HP, and return to it at the second one.
UPDATE Defines SET Value = 35 WHERE Name = 'BARBARIAN_TRIBE_RETREAT_PERCENT';
UPDATE Defines SET Value = 70 WHERE Name = 'BARBARIAN_TRIBE_RETURN_PERCENT';
-- The king leaves it at the first percentage, and needs the second one to return to it or to begin a campaign.
UPDATE Defines SET Value = 50 WHERE Name = 'BARBARIAN_KING_RETREAT_PERCENT';
UPDATE Defines SET Value = 75 WHERE Name = 'BARBARIAN_KING_HEALTH_PERCENT';

-- Experience. 1 = wild kings gain experience in every fight and choose promotions, and keep both when they are won over.
-- 0 = they gain none before that. Their troops and other barbarians never gain any.
UPDATE Defines SET Value = 1 WHERE Name = 'BARBARIAN_KING_GAINS_EXPERIENCE';

-- Land and cities. 1 = barbarians pay nothing for units, choose no pantheon or ideology, may enter their own land early, and are not
-- killed with their last city. Capitals that they hold still count for a conquest victory. New barbarian units learn at the normal rate.
-- 0 = the same, because the DLL always applies these rules in games with kings.
UPDATE Defines SET Value = 1 WHERE Name = 'BARBARIAN_EMPIRE_RULES';

-- ==================== Campaigns ====================
-- The king leads his troops against the cities of civilizations and city-states. They meet this far from a city, and once half of
-- them or the king himself are there, they wait at most so many turns for the rest.
UPDATE Defines SET Value = 4 WHERE Name = 'BARBARIAN_TRIBE_MEETING_DISTANCE';
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_TRIBE_MEETING_TURNS';
-- Turns between two campaigns. A tribe that holds the original capital of a civilization does not wait.
UPDATE Defines SET Value = 5 WHERE Name = 'BARBARIAN_TRIBE_PAUSE_TURNS';

-- Invasions. At least so many units, the guards not included, go from city to city. They begin with one that they expect to take in so many turns.
UPDATE Defines SET Value = 8 WHERE Name = 'BARBARIAN_INVASION_MIN_UNITS';
UPDATE Defines SET Value = 8 WHERE Name = 'BARBARIAN_INVASION_SIEGE_TURNS';
-- The cities are within this distance of one of the tribe's own, or of its king while he is out.
UPDATE Defines SET Value = 20 WHERE Name = 'BARBARIAN_INVASION_RANGE';
-- If no civilization is that close any more, the tribe goes this far. 0 = it stays at home.
UPDATE Defines SET Value = 40 WHERE Name = 'BARBARIAN_INVASION_FAR_RANGE';
-- They keep it up for at least so many turns, counted again from each city that they take. Only with fewer than so many units left do
-- they go home earlier.
UPDATE Defines SET Value = 20 WHERE Name = 'BARBARIAN_INVASION_COMMIT_TURNS';
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_INVASION_RETREAT_UNITS';
-- New troops follow them as soon as there are so many.
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_INVASION_REINFORCEMENTS';
-- Every tribe first looks for a city that no other one is after. If there is none, so many of them go for the same: 1 = the others wait.
-- Tribes on land and tribes at sea count separately.
UPDATE Defines SET Value = 2 WHERE Name = 'BARBARIAN_INVASION_TRIBES_PER_CITY';
-- City-states are worth more to a tribe than civilizations, in percent: what it costs to take or raid one of their cities, in turns and
-- the like, counts this much less. At 150 a city-state's city that would fall in 9 turns counts as a civilization's that falls in 6.
-- 100 = no difference. The tribe holds the capital of a city-state, and whoever frees it can give it back.
UPDATE Defines SET Value = 150 WHERE Name = 'BARBARIAN_INVASION_MINOR_PERCENT';

-- Raids. A tribe that cannot take a city yet sends at least so many units, the guards not included, to pillage the land around one
-- within this distance. Ships raid as far as they invade.
UPDATE Defines SET Value = 5 WHERE Name = 'BARBARIAN_RAID_MIN_UNITS';
UPDATE Defines SET Value = 12 WHERE Name = 'BARBARIAN_RAID_RANGE';
-- They go home after so many turns, or when they have lost this percentage of their strength.
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_RAID_TURNS';
UPDATE Defines SET Value = 50 WHERE Name = 'BARBARIAN_RAID_LOSS_PERCENT';
-- The land around a city reaches this far. Defenders within it count, too.
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_RAID_DEFENSE_RANGE';

-- ==================== Sieges by computer players ====================
-- Computer players plan attacks on the cities that kings hold, with the same armies as in a war against a civilization. They only know
-- the cities that they have found, and judge them by what they see. Their home defense and every guard of a city stay, and a war that
-- goes badly comes first. 0 = their units only attack such a city when they happen to see it.
UPDATE Defines SET Value = 1 WHERE Name = 'BARBARIAN_SIEGES';
-- 1 = they also sail to cities that they cannot walk to. 0 = only sieges over land: landings rarely take a city.
UPDATE Defines SET Value = 0 WHERE Name = 'BARBARIAN_SIEGE_BY_SEA';
-- Tiles from one of their own cities to the target.
UPDATE Defines SET Value = 20 WHERE Name = 'BARBARIAN_SIEGE_RANGE';
-- They go if their army is this strong compared to what they see of the defense, in percent, and turn back below the second number.
UPDATE Defines SET Value = 150 WHERE Name = 'BARBARIAN_SIEGE_STRENGTH_PERCENT';
UPDATE Defines SET Value = 75 WHERE Name = 'BARBARIAN_SIEGE_RETREAT_PERCENT';
-- An army that has not reached the city after so many turns goes home.
UPDATE Defines SET Value = 30 WHERE Name = 'BARBARIAN_SIEGE_MAX_TURNS';
-- What a city is worth to them, in percent of an ordinary one of its size: the king's own, and with Raging Barbarians so much more for
-- each other city that he holds, because the victor gets them all.
UPDATE Defines SET Value = 200 WHERE Name = 'BARBARIAN_SIEGE_KING_PERCENT';
UPDATE Defines SET Value = 100 WHERE Name = 'BARBARIAN_SIEGE_EMPIRE_PERCENT';
-- One that is this close to a city of theirs is a threat, and its value is multiplied by this percentage.
UPDATE Defines SET Value = 8 WHERE Name = 'BARBARIAN_SIEGE_THREAT_RANGE';
UPDATE Defines SET Value = 150 WHERE Name = 'BARBARIAN_SIEGE_THREAT_PERCENT';

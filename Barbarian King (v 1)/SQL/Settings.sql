-- ==================== Settings ====================
-- How many barbarians there are and when kings appear. Every number can be changed on its own.

-- More camps. One camp for so many land tiles that no civilization can see: half of Super Power's number.
UPDATE Worlds SET FogTilesPerBarbarianCamp = FogTilesPerBarbarianCamp / 2;
-- Tiles between two camps (Super Power: 7)
UPDATE Defines SET Value = 4 WHERE Name = 'BARBARIAN_CAMP_MINIMUM_DISTANCE_ANOTHER_CAMP';
-- While camps are missing, a new one appears in 3 of 4 turns (Super Power: 2, which means 1 of 2 turns)
UPDATE Defines SET Value = 4 WHERE Name = 'BARBARIAN_CAMP_ODDS_OF_NEW_CAMP_SPAWNING';

-- More units. Each camp waits half as long between two units.
UPDATE GameSpeeds SET BarbPercent = BarbPercent / 2;

-- Kings. The first turn with a king and his city, and the chance in percent that a camp becomes one, per camp and turn.
-- Every camp tries on its own, so several kings rise early: about 3 of 8 by turn 20 and 6 by turn 40 on a Standard map with city-states.
-- These are for Standard speed. Other speeds change them like the cost of buildings (GameSpeeds.ConstructPercent).
UPDATE Defines SET Value = 5 WHERE Name = 'BARBARIAN_CITY_START_TURN';
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_CITY_CHANCE_PERCENT';
-- His city trains troops this much faster, in percent: 1000 = 11 times as fast. The DLL's own number is 200.
UPDATE Defines SET Value = 1000 WHERE Name = 'BARBARIAN_CITY_UNIT_PRODUCTION_MODIFIER';
-- It stops while this many barbarian units are within five tiles of it. Those of the closer camps count too.
-- With a low number the faster training is wasted: at 6 the city stood idle in 82% of the turns, at 12 in 52% and at 20 in 23%.
-- Higher numbers mean bigger and more frequent raids, and smaller civilizations.
UPDATE Defines SET Value = 20 WHERE Name = 'BARBARIAN_CITY_MAX_UNITS_NEARBY';

-- Raids. The barbarians near a king's city are his troops. They gather around it, raid the cities of civilizations and come back.
-- Turns are for Standard speed, as above. The strength of a unit is its Combat or Ranged Strength, whichever is higher, and less
-- if it is wounded.

-- His troops are the barbarian units within this distance of his city.
UPDATE Defines SET Value = 5 WHERE Name = 'BARBARIAN_KING_MUSTER_RANGE';
-- HP that barbarian units regain each turn in or next to his city. They heal nowhere else.
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_KING_CITY_HEAL';
-- He raids cities within this distance of his own. 0 = no raids, and his troops roam like other barbarians.
UPDATE Defines SET Value = 12 WHERE Name = 'BARBARIAN_RAID_RANGE';

-- So many units stay at home as guards, and a raid needs at least so many others.
UPDATE Defines SET Value = 2 WHERE Name = 'BARBARIAN_RAID_GUARDS';
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_RAID_MIN_UNITS';
-- The defense is the strength of the city and of its owner's units within this distance. Raiders also pillage only this close to the city.
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_RAID_DEFENSE_RANGE';
-- With this percentage of the defense they storm the city. If they are not that strong after so many turns, they go to pillage.
UPDATE Defines SET Value = 150 WHERE Name = 'BARBARIAN_RAID_ASSAULT_PERCENT';
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_RAID_WAIT_TURNS';

-- They meet this far from the city. Once half of them are there, they wait at most so many turns for the rest.
UPDATE Defines SET Value = 4 WHERE Name = 'BARBARIAN_RAID_MEETING_DISTANCE';
UPDATE Defines SET Value = 3 WHERE Name = 'BARBARIAN_RAID_MEETING_TURNS';
-- They go home after so many turns of fighting, when they have lost this percentage of their strength, or when the city has paid a
-- ransom. The next raid starts at least so many turns later.
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_RAID_TURNS';
UPDATE Defines SET Value = 50 WHERE Name = 'BARBARIAN_RAID_LOSS_PERCENT';
UPDATE Defines SET Value = 8 WHERE Name = 'BARBARIAN_RAID_PAUSE_TURNS';

-- The king comes along if the raiders have this percentage of the defense. 0 = kings always stay at home.
UPDATE Defines SET Value = 200 WHERE Name = 'BARBARIAN_RAID_KING_PERCENT';
-- He needs this percentage of his HP for it, and goes home when he is down to the second one.
UPDATE Defines SET Value = 75 WHERE Name = 'BARBARIAN_RAID_KING_HEALTH_PERCENT';
UPDATE Defines SET Value = 50 WHERE Name = 'BARBARIAN_RAID_KING_RETREAT_PERCENT';

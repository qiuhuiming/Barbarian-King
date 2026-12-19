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
-- A camp waits while more than this many barbarian units are within four tiles of it (Super Power: 2)
UPDATE Defines SET Value = 3 WHERE Name = 'MAX_BARBARIANS_FROM_CAMP_NEARBY';

-- Kings. The first turn with a king and his city, and the chance in percent that a camp becomes one, per camp and turn.
-- These are for Standard speed. Other speeds change them like the cost of buildings (GameSpeeds.ConstructPercent).
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_CITY_START_TURN';
UPDATE Defines SET Value = 1 WHERE Name = 'BARBARIAN_CITY_CHANCE_PERCENT';
-- His city trains no more troops while this many barbarian units are within five tiles of it. Those of the closer camps count too (default: 6)
UPDATE Defines SET Value = 10 WHERE Name = 'BARBARIAN_CITY_MAX_UNITS_NEARBY';

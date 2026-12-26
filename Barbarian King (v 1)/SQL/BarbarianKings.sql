-- ==================== Barbarian Kings ====================
-- The MPDLL tables BarbarianKings and BarbarianCity_FreeBuildings let a barbarian camp turn into a city ruled by a king,
-- who joins whoever defeats him or takes his city. A row in BarbarianKings is all it takes to bring a king into the game.

-- What every barbarian city starts with
INSERT INTO BarbarianCity_FreeBuildings(BuildingType) VALUES
('BUILDING_WALLS'),
('BUILDING_BARRACKS'),
('BUILDING_ARMORY');

-- What plunder can bring to a king's city with the game option Raging Barbarians (BARBARIAN_TRIBE_RAGING_PLUNDER in Settings.sql): the
-- buildings for Food and Production that Super Power lets barbarians have. A city gets the cheapest one that it could build itself, with
-- what barbarians know, the land around it and its resources. The later ones, such as the Factory, are closed to barbarians in Super
-- Power (Civilization_BuildingClassOverrides), so a row for them here would do nothing.
INSERT INTO BarbarianCity_PlunderBuildings(BuildingType) SELECT Type FROM Buildings WHERE Type IN (
'BUILDING_FISH_FARM',
'BUILDING_GRANARY',
'BUILDING_WATERMILL',
'BUILDING_CISTERN',
'BUILDING_STONE_WORKS',
'BUILDING_GRAIN_MILL',
'BUILDING_LIGHTHOUSE',
'BUILDING_WORKSHOP',
'BUILDING_WINDMILL',
'BUILDING_SAWMILL',
'BUILDING_GRAIN_DEPOT');

-- Icons and flags, one column per king: Vercingetorix, Fritigern, Theodoric, Arminius, Rollo, Alfred, Genseric, Modu.
-- The promotion sheet holds the kings' shared promotion, then Fritigern's. The ability sheet has the kings' abilities in the same
-- columns as above. The second row holds the cooldown for Alfred's burh (13).
INSERT INTO IconTextureAtlases(Atlas, IconSize, Filename, IconsPerRow, IconsPerColumn) VALUES
('SP_BARBARIAN_KING_ATLAS', 256, 'SPBarbarianKings256.dds', 8, 1),
('SP_BARBARIAN_KING_ATLAS', 128, 'SPBarbarianKings128.dds', 8, 1),
('SP_BARBARIAN_KING_ATLAS',  80, 'SPBarbarianKings80.dds',  8, 1),
('SP_BARBARIAN_KING_ATLAS',  64, 'SPBarbarianKings64.dds',  8, 1),
('SP_BARBARIAN_KING_ATLAS',  45, 'SPBarbarianKings45.dds',  8, 1),
('SP_BARBARIAN_KING_ATLAS',  32, 'SPBarbarianKings32.dds',  8, 1),
('SP_BARBARIAN_KING_FLAG_ATLAS', 32, 'SPBarbarianKingFlags.dds', 8, 1),
('SP_BARBARIAN_KING_BURH_ATLAS', 256, 'SPBarbarianKingBurh256.dds', 1, 1),
('SP_BARBARIAN_KING_BURH_ATLAS', 128, 'SPBarbarianKingBurh128.dds', 1, 1),
('SP_BARBARIAN_KING_BURH_ATLAS',  80, 'SPBarbarianKingBurh80.dds',  1, 1),
('SP_BARBARIAN_KING_BURH_ATLAS',  64, 'SPBarbarianKingBurh64.dds',  1, 1),
('SP_BARBARIAN_KING_BURH_ATLAS',  45, 'SPBarbarianKingBurh45.dds',  1, 1),
('SP_BARBARIAN_KING_BURH_ATLAS',  32, 'SPBarbarianKingBurh32.dds',  1, 1),
('SP_BARBARIAN_KING_BURH_FLAG_ATLAS', 32, 'SPBarbarianKingBurhFlag.dds', 1, 1),
('SP_BARBARIAN_KING_PROMOTION_ATLAS', 256, 'SPBarbarianKingPromotions256.dds', 2, 1),
('SP_BARBARIAN_KING_PROMOTION_ATLAS',  64, 'SPBarbarianKingPromotions64.dds',  2, 1),
('SP_BARBARIAN_KING_PROMOTION_ATLAS',  45, 'SPBarbarianKingPromotions45.dds',  2, 1),
('SP_BARBARIAN_KING_PROMOTION_ATLAS',  32, 'SPBarbarianKingPromotions32.dds',  2, 1),
('SP_BARBARIAN_KING_PROMOTION_ATLAS',  16, 'SPBarbarianKingPromotions16.dds',  2, 1),
('SP_BARBARIAN_KING_ABILITY_ATLAS', 256, 'SPBarbarianKingAbilities256.dds', 8, 2),
('SP_BARBARIAN_KING_ABILITY_ATLAS',  64, 'SPBarbarianKingAbilities64.dds',  8, 2),
('SP_BARBARIAN_KING_ABILITY_ATLAS',  45, 'SPBarbarianKingAbilities45.dds',  8, 2),
('SP_BARBARIAN_KING_ABILITY_ATLAS',  32, 'SPBarbarianKingAbilities32.dds',  8, 2),
('SP_BARBARIAN_KING_ABILITY_ATLAS',  16, 'SPBarbarianKingAbilities16.dds',  8, 2);

-- ==================== Promotions ====================
-- Every king has the first one (at sea PROMOTION_BARBARIAN_SEA_KING), his own ability and Super Power's Quick Study (see Unit_FreePromotions below). He keeps them when he is captured and when he is upgraded.
INSERT INTO UnitPromotions(Type, PortraitIndex, IconAtlas, LostWithUpgrade) VALUES
('PROMOTION_BARBARIAN_KING',       0, 'SP_BARBARIAN_KING_PROMOTION_ATLAS', 0),
('PROMOTION_KING_VERCINGETORIX',   0, 'SP_BARBARIAN_KING_ABILITY_ATLAS',   0),
('PROMOTION_KING_FRITIGERN',       1, 'SP_BARBARIAN_KING_PROMOTION_ATLAS', 0),
('PROMOTION_KING_THEODORIC',       2, 'SP_BARBARIAN_KING_ABILITY_ATLAS',   0),
('PROMOTION_KING_ARMINIUS',        3, 'SP_BARBARIAN_KING_ABILITY_ATLAS',   0),
('PROMOTION_KING_ROLLO',           4, 'SP_BARBARIAN_KING_ABILITY_ATLAS',   0),
('PROMOTION_KING_ALFRED',          5, 'SP_BARBARIAN_KING_ABILITY_ATLAS',   0),
('PROMOTION_KING_GENSERIC',        6, 'SP_BARBARIAN_KING_ABILITY_ATLAS',   0),
('PROMOTION_KING_MODU',            7, 'SP_BARBARIAN_KING_ABILITY_ATLAS',   0),
('PROMOTION_KING_BURH_COOLDOWN',  13, 'SP_BARBARIAN_KING_ABILITY_ATLAS',   0);
-- The seven tactics use the icons of their Super Power unit lines. They are
-- separate promotions so that learning one never changes the winner's unit type.
INSERT INTO UnitPromotions(Type, PortraitIndex, IconAtlas, LostWithUpgrade) VALUES
('PROMOTION_KING_THEODORIC_TESTUDO',  40, 'SP_PROMOTION_ATLAS', 0),
('PROMOTION_KING_THEODORIC_PHALANX',  42, 'SP_PROMOTION_ATLAS', 0),
('PROMOTION_KING_THEODORIC_CAVALRY',  49, 'SP_PROMOTION_ATLAS', 0),
('PROMOTION_KING_THEODORIC_SKIRMISH', 51, 'SP_PROMOTION_ATLAS', 0),
('PROMOTION_KING_THEODORIC_ARCHERY',  44, 'SP_PROMOTION_ATLAS', 0),
('PROMOTION_KING_THEODORIC_SIEGE',    45, 'SP_PROMOTION_ATLAS', 0),
('PROMOTION_KING_THEODORIC_SCOUT',    37, 'PROMOTION_ATLAS',    0);
-- The two kings at sea have this one instead of PROMOTION_BARBARIAN_KING. It comes last, so that the IDs of the others stay as they were.
INSERT INTO UnitPromotions(Type, PortraitIndex, IconAtlas, LostWithUpgrade) VALUES
('PROMOTION_BARBARIAN_SEA_KING',   0, 'SP_BARBARIAN_KING_PROMOTION_ATLAS', 0);

UPDATE UnitPromotions SET Description = 'TXT_KEY_' || Type, Help = 'TXT_KEY_' || Type || '_HELP', Sound = 'AS2D_IF_LEVELUP', CannotBeChosen = 1, PediaType = 'PEDIA_ATTRIBUTES', PediaEntry = 'TXT_KEY_' || Type
WHERE IconAtlas IN ('SP_BARBARIAN_KING_PROMOTION_ATLAS', 'SP_BARBARIAN_KING_ABILITY_ATLAS')
   OR Type GLOB 'PROMOTION_KING_THEODORIC_*';

-- NoAutoDisband: only his owner can disband him, not an empty treasury or a computer player who tidies up
UPDATE UnitPromotions SET CombatPercent = 50, MaxHitPointsChange = 50, NoAutoDisband = 1, KeepBaseCombatOnUpgrade = 1 WHERE Type = 'PROMOTION_BARBARIAN_KING';
-- Kings at sea: only half the Combat Strength, because Super Power's Trireme already has 60 and the land units that kings begin as 18 to 26
UPDATE UnitPromotions SET CombatPercent = 25, MaxHitPointsChange = 50, NoAutoDisband = 1, KeepBaseCombatOnUpgrade = 1 WHERE Type = 'PROMOTION_BARBARIAN_SEA_KING';
-- Vercingetorix gains 10% of the strength of all enemies within 2 tiles
UPDATE UnitPromotions SET NearbyEnemyStrengthPercent = 10, NearbyEnemyStrengthRange = 2 WHERE Type = 'PROMOTION_KING_VERCINGETORIX';
-- Fritigern: LostAllMovesAttackCity is a counter, and -1 cancels the heavy cavalry's loss of all movement when it attacks a city
UPDATE UnitPromotions
SET MovesChange = 1, ExtraAttacks = 1, CanMoveAfterAttacking = 1, FreePillageMoves = 1, LostAllMovesAttackCity = -1,
    ImprovementPillageGoldModifier = 100, ImprovementPillageHeal = 20
WHERE Type = 'PROMOTION_KING_FRITIGERN';

-- Theodoric learns each tactic once, even if he defeats several classes in that line.
UPDATE UnitPromotions SET RangedDefenseMod = 25 WHERE Type = 'PROMOTION_KING_THEODORIC_TESTUDO';
INSERT INTO UnitPromotions_UnitCombatMods(PromotionType, UnitCombatType, Modifier)
VALUES ('PROMOTION_KING_THEODORIC_PHALANX', 'UNITCOMBAT_MOUNTED', 50);
UPDATE UnitPromotions SET MovesChange = 1 WHERE Type = 'PROMOTION_KING_THEODORIC_CAVALRY';
UPDATE UnitPromotions SET CanMoveAfterAttacking = 1 WHERE Type = 'PROMOTION_KING_THEODORIC_SKIRMISH';
UPDATE UnitPromotions SET RangeChange = 1, RangedStrengthFromCombatPercent = 100 WHERE Type = 'PROMOTION_KING_THEODORIC_ARCHERY';
UPDATE UnitPromotions SET CityAttack = 50 WHERE Type = 'PROMOTION_KING_THEODORIC_SIEGE';
UPDATE UnitPromotions SET VisibilityChange = 2 WHERE Type = 'PROMOTION_KING_THEODORIC_SCOUT';

-- Unique replacements share the reward of their class. List independent SP classes explicitly:
-- a cruiser tank shares the light cavalry promotion and a caravel shares the scout promotion.
INSERT INTO UnitPromotions_KillRewards(PromotionType, KilledUnitClassType, GrantedPromotionType)
SELECT 'PROMOTION_KING_THEODORIC', Type, 'PROMOTION_KING_THEODORIC_' || Tactic
FROM (
    SELECT Type, CASE
        WHEN Type IN ('UNITCLASS_SWORDSMAN', 'UNITCLASS_LONGSWORDSMAN', 'UNITCLASS_SPARTAN300',
                      'UNITCLASS_MUSKETMAN', 'UNITCLASS_MUSKETEER', 'UNITCLASS_RIFLEMAN', 'UNITCLASS_GREAT_WAR_INFANTRY',
                      'UNITCLASS_FOREIGNLEGION', 'UNITCLASS_INFANTRY', 'UNITCLASS_MOTORISED_INFANTRY', 'UNITCLASS_MECHANIZED_INFANTRY') THEN 'TESTUDO'
        WHEN Type IN ('UNITCLASS_SPEARMAN', 'UNITCLASS_PIKEMAN', 'UNITCLASS_TERCIO', 'UNITCLASS_LANDSKNECHT') THEN 'PHALANX'
        WHEN Type IN ('UNITCLASS_HORSEMAN', 'UNITCLASS_KNIGHT', 'UNITCLASS_LANCER', 'UNITCLASS_TEUTONIC_KNIGHT', 'UNITCLASS_ELITE_RIDER') THEN 'CAVALRY'
        WHEN Type IN ('UNITCLASS_CHARIOT_ARCHER', 'UNITCLASS_MEDIEVAL_CHARIOT', 'UNITCLASS_BOMBARD', 'UNITCLASS_CAVALRY', 'UNITCLASS_NUMIDIAN') THEN 'SKIRMISH'
        WHEN Type IN ('UNITCLASS_ARCHER', 'UNITCLASS_COMPOSITE_BOWMAN', 'UNITCLASS_CROSSBOWMAN', 'UNITCLASS_LONGBOWMAN',
                      'UNITCLASS_VOLLEY_GUN', 'UNITCLASS_GATLINGGUN', 'UNITCLASS_MACHINE_GUN', 'UNITCLASS_ELITE_SNIPER') THEN 'ARCHERY'
        WHEN Type IN ('UNITCLASS_CATAPULT', 'UNITCLASS_TREBUCHET', 'UNITCLASS_CULVERIN', 'UNITCLASS_CANNON',
                      'UNITCLASS_HOWITZER', 'UNITCLASS_ARTILLERY', 'UNITCLASS_SELF_PROPELLED_ARTILLERY',
                      'UNITCLASS_SUPER_HOWITZER', 'UNITCLASS_CRUSADER_ARTILLERY') THEN 'SIEGE'
        WHEN Type IN ('UNITCLASS_SCOUT', 'UNITCLASS_EXPLORERX') THEN 'SCOUT'
    END AS Tactic
    FROM UnitClasses
)
WHERE Tactic IS NOT NULL;

-- Arminius uses the same detection rules as Super Power's forest concealment.
UPDATE UnitPromotions
SET Invisible = 'INVISIBLE_SUBMARINE', SeeInvisible = 'INVISIBLE_SUBMARINE',
    FeatureInvisible = 'FEATURE_JUNGLE', FeatureInvisible2 = 'FEATURE_FOREST'
WHERE Type = 'PROMOTION_KING_ARMINIUS';
INSERT INTO UnitPromotions_Features(PromotionType, FeatureType, IgnoreFeatureCost, FirstAttackDamage) VALUES
('PROMOTION_KING_ARMINIUS', 'FEATURE_FOREST', 1, 25),
('PROMOTION_KING_ARMINIUS', 'FEATURE_JUNGLE', 1, 25);

-- Rollo raids two more improvements on a pillage or a city attack.
UPDATE UnitPromotions SET MaxHitPointsChange = 50, PillageExtraPlots = 2, CityAttackPillagePlots = 2
WHERE Type = 'PROMOTION_KING_ROLLO';
-- Alfred can shoot at his neighbors, and he builds burhs (see below)
UPDATE UnitPromotions SET RangeChange = 1, RangedStrengthFromCombatPercent = 100, GarrisonedFortHeal = 50 WHERE Type = 'PROMOTION_KING_ALFRED';
UPDATE UnitPromotions SET RemoveAfterXTurns = 5 WHERE Type = 'PROMOTION_KING_BURH_COOLDOWN';
-- Any unit of Genseric's owner can take the city while the siege lasts.
UPDATE UnitPromotions SET MaxHitPointsChange = 50, CityAttackSiegeTurns = 2, SiegeCaptureRadius = 5, SiegeCaptureDamage = 30
WHERE Type = 'PROMOTION_KING_GENSERIC';
-- Modu shoots while he rides. CombatPercent makes him stronger than the other kings, hand to hand and with every arrow: it adds to the
-- 50 of the kings on land above, so 30 here means 32 and 18 instead of 27 and 15 at the start. Change this number to tune him.
UPDATE UnitPromotions SET MoveShotDamagePercent = 50, CombatPercent = 30 WHERE Type = 'PROMOTION_KING_MODU';

-- ==================== The kings ====================
-- One row per king. Icon is his column in the sheets above. BaseUnit gives him his strength, movement, promotions and upgrades, and SoundsLike
-- his sounds and gait. LandWeight and SeaWeight say how likely he is, compared with the others, at an inland and at a coastal camp.
-- Art supplies the formation, guards and strategic icon. Size scales the king relative to his animation rig.
CREATE TABLE BarbarianKingSetup(Icon INTEGER, King TEXT, BaseUnit TEXT, SoundsLike TEXT, LandWeight INTEGER, SeaWeight INTEGER, CityName TEXT, Art TEXT, Size REAL, Guards INTEGER);
INSERT INTO BarbarianKingSetup(Icon, King, BaseUnit, SoundsLike, LandWeight, SeaWeight, CityName, Art, Size, Guards) VALUES
(0, 'VERCINGETORIX', 'UNIT_SWORDSMAN',      'UNIT_SWORDSMAN',        100,  50, 'TXT_KEY_CITY_NAME_GAUL',      'ART_DEF_UNIT_U_CELT_PICTISH_WARRIOR',   1.24,  9),
(1, 'FRITIGERN',     'UNIT_HORSEMAN',       'UNIT_HORSEMAN',         100,  50, 'TXT_KEY_CITY_NAME_VISIGOTH',  'ART_DEF_UNIT_U_GREEK_COMPANIONCAVALRY', 1.14,  4),
(2, 'THEODORIC',     'UNIT_SWORDSMAN',      'UNIT_SWORDSMAN',        100,  50, 'TXT_KEY_CITY_NAME_OSTROGOTH', 'ART_DEF_UNIT_U_ROMAN_LEGION',           1.18, 11),
(3, 'ARMINIUS',      'UNIT_HORSEMAN',       'UNIT_HORSEMAN',         100,  50, 'TXT_KEY_CITY_NAME_CHERUSCI',  'ART_DEF_UNIT_U_BYZANTIUM_CATAPHRACT',   1.14,  4),
(4, 'ROLLO',         'UNIT_TRIREME',        'UNIT_TRIREME',            0, 100, 'TXT_KEY_CITY_NAME_VIKING',    'ART_DEF_UNIT_DANISH_DRAGONSHIP',        1.2,   0),
(5, 'ALFRED',        'UNIT_SWORDSMAN',      'UNIT_SWORDSMAN',        100,  50, 'TXT_KEY_CITY_NAME_SAXON',     'ART_DEF_UNIT_U_SAXON_HUSCARL',          1.18,  4),
(6, 'GENSERIC',      'UNIT_TRIREME',        'UNIT_TRIREME',            0, 100, 'TXT_KEY_CITY_NAME_VANDAL',    'ART_DEF_UNIT_U_CARTHAGE_QUINQUEREME',   1.2,   0),
(7, 'MODU',          'UNIT_CHARIOT_ARCHER', 'UNIT_HUN_HORSE_ARCHER', 100,  50, 'TXT_KEY_CITY_NAME_HSUNGNU',   'ART_DEF_UNIT_U_HUNS_HORSE_ARCHER',      1.15,  4);

-- All kings share one class. It cannot be trained. Super Power has told barbarians which classes are not for them before
-- this mod loads, so the kings add themselves to that list.
INSERT INTO UnitClasses(Type, Description, DefaultUnit) VALUES
('UNITCLASS_BARBARIAN_KING', 'TXT_KEY_UNITCLASS_BARBARIAN_KING', 'UNIT_BARBARIAN_KING_FRITIGERN');
INSERT INTO Civilization_UnitClassOverrides(CivilizationType, UnitClassType, UnitType) VALUES
('CIVILIZATION_BARBARIAN', 'UNITCLASS_BARBARIAN_KING', NULL);

-- Help is that of the ordinary unit he fights as. The Civilopedia adds the text of his own ability to it
-- NoTroopConsume: Super Power disbands every new unit of a player who has more troops than he may, and a king must not be lost that way
INSERT INTO Units(Type, Description, Civilopedia, Strategy, Help, Class, CombatClass, Domain, DefaultUnitAI, Combat, RangedCombat, Range, Cost, Moves, BaseSightRange, MilitarySupport, MilitaryProduction, Pillage, Mechanized,
    GoodyHutUpgradeUnitClass, AdvancedStartCost, MinAreaSize, CombatLimit, XPValueAttack, XPValueDefense, NoTroopConsume, MoveRate, ShowInPedia, UnitArtInfo, UnitFlagIconOffset, UnitFlagAtlas, PortraitIndex, IconAtlas)
SELECT 'UNIT_BARBARIAN_KING_' || k.King, 'TXT_KEY_UNIT_BARBARIAN_KING_' || k.King, 'TXT_KEY_UNIT_BARBARIAN_KING_' || k.King || '_TEXT', 'TXT_KEY_UNIT_BARBARIAN_KING_STRATEGY', u.Help,
    'UNITCLASS_BARBARIAN_KING', u.CombatClass, u.Domain, u.DefaultUnitAI, u.Combat, u.RangedCombat, u.Range, -1, u.Moves, u.BaseSightRange, u.MilitarySupport, u.MilitaryProduction, u.Pillage, u.Mechanized,
    u.GoodyHutUpgradeUnitClass, -1, u.MinAreaSize, u.CombatLimit, u.XPValueAttack, u.XPValueDefense, 1, s.MoveRate, 1, 'ART_DEF_UNIT_BARBARIAN_KING_' || k.King, k.Icon, 'SP_BARBARIAN_KING_FLAG_ATLAS', k.Icon, 'SP_BARBARIAN_KING_ATLAS'
FROM BarbarianKingSetup k JOIN Units u ON u.Type = k.BaseUnit JOIN Units s ON s.Type = k.SoundsLike ORDER BY k.Icon;
-- Modu rides like a Hun Horse Archer from the start, 1 Move more than the Chariot Archer
UPDATE Units SET Moves = 6 WHERE Type = 'UNIT_BARBARIAN_KING_MODU';

INSERT INTO Unit_AITypes(UnitType, UnitAIType)          SELECT 'UNIT_BARBARIAN_KING_' || k.King, t.UnitAIType           FROM BarbarianKingSetup k JOIN Unit_AITypes t        ON t.UnitType = k.BaseUnit;
INSERT INTO Unit_Flavors(UnitType, FlavorType, Flavor)  SELECT 'UNIT_BARBARIAN_KING_' || k.King, t.FlavorType, t.Flavor FROM BarbarianKingSetup k JOIN Unit_Flavors t        ON t.UnitType = k.BaseUnit;
INSERT INTO Unit_ClassUpgrades(UnitType, UnitClassType) SELECT 'UNIT_BARBARIAN_KING_' || k.King, t.UnitClassType        FROM BarbarianKingSetup k JOIN Unit_ClassUpgrades t  ON t.UnitType = k.BaseUnit;
INSERT INTO Unit_FreePromotions(UnitType, PromotionType) SELECT 'UNIT_BARBARIAN_KING_' || k.King, t.PromotionType       FROM BarbarianKingSetup k JOIN Unit_FreePromotions t ON t.UnitType = k.BaseUnit;
INSERT INTO Unit_FreePromotions(UnitType, PromotionType) SELECT 'UNIT_BARBARIAN_KING_' || k.King, CASE u.Domain WHEN 'DOMAIN_SEA' THEN 'PROMOTION_BARBARIAN_SEA_KING' ELSE 'PROMOTION_BARBARIAN_KING' END
FROM BarbarianKingSetup k JOIN Units u ON u.Type = k.BaseUnit;
INSERT INTO Unit_FreePromotions(UnitType, PromotionType) SELECT 'UNIT_BARBARIAN_KING_' || King, 'PROMOTION_KING_' || King  FROM BarbarianKingSetup;
-- Quick Study doubles the experience he gains, also while he is wild (BARBARIAN_KING_GAINS_EXPERIENCE).
INSERT INTO Unit_FreePromotions(UnitType, PromotionType) SELECT 'UNIT_BARBARIAN_KING_' || King, 'PROMOTION_GAIN_EXPERIENCE' FROM BarbarianKingSetup;
INSERT INTO UnitGameplay2DScripts(UnitType, SelectionSound, FirstSelectionSound)
SELECT 'UNIT_BARBARIAN_KING_' || k.King, t.SelectionSound, t.FirstSelectionSound FROM BarbarianKingSetup k JOIN UnitGameplay2DScripts t ON t.UnitType = k.SoundsLike;

INSERT INTO BarbarianKings(Type, UnitType, LineUnitClassType, CityName, LandWeight, SeaWeight)
SELECT 'BARBARIAN_KING_' || k.King, 'UNIT_BARBARIAN_KING_' || k.King, u.Class, k.CityName, k.LandWeight, k.SeaWeight FROM BarbarianKingSetup k JOIN Units u ON u.Type = k.BaseUnit ORDER BY k.Icon;

-- ==================== Alfred's burhs ====================
-- A burh is the improvement and the immobile garrison of Super Power's citadel, for an earlier time. Outside its owner's borders the garrison
-- loses 50 HP per turn like that of a citadel, which Alfred makes up for while he stays there. It becomes a real citadel with Gunpowder.
INSERT INTO UnitClasses(Type, Description, DefaultUnit) VALUES
('UNITCLASS_BARBARIAN_KING_BURH', 'TXT_KEY_UNIT_BARBARIAN_KING_BURH', 'UNIT_BARBARIAN_KING_BURH');
INSERT INTO Civilization_UnitClassOverrides(CivilizationType, UnitClassType, UnitType) VALUES
('CIVILIZATION_BARBARIAN', 'UNITCLASS_BARBARIAN_KING_BURH', NULL);
INSERT INTO Units(Type, Description, Civilopedia, Strategy, Help, Class, CombatClass, Domain, DefaultUnitAI, Combat, RangedCombat, Range, Cost, Moves, Immobile, BaseSightRange, MilitarySupport, MilitaryProduction, Mechanized,
    HurryCostModifier, AdvancedStartCost, CombatLimit, XPValueAttack, XPValueDefense, ExtraMaintenanceCost, NoTroopConsume, BoundLandImprovement, BoundWaterImprovement, MoveRate, ShowInPedia,
    UnitArtInfo, UnitFlagIconOffset, UnitFlagAtlas, PortraitIndex, IconAtlas)
SELECT 'UNIT_BARBARIAN_KING_BURH', 'TXT_KEY_UNIT_BARBARIAN_KING_BURH', 'TXT_KEY_UNIT_BARBARIAN_KING_BURH_TEXT', c.Strategy, c.Help, 'UNITCLASS_BARBARIAN_KING_BURH', c.CombatClass, c.Domain, c.DefaultUnitAI, 30, 30, c.Range, -1, c.Moves, c.Immobile, 3,
    c.MilitarySupport, c.MilitaryProduction, c.Mechanized, c.HurryCostModifier, -1, c.CombatLimit, c.XPValueAttack, c.XPValueDefense, 4, c.NoTroopConsume, c.BoundLandImprovement, c.BoundWaterImprovement, c.MoveRate, 1,
    a.UnitArtInfo, 0, 'SP_BARBARIAN_KING_BURH_FLAG_ATLAS', 0, 'SP_BARBARIAN_KING_BURH_ATLAS'
FROM Units c JOIN Units a ON a.Type = 'UNIT_CATAPULT' WHERE c.Type = 'UNIT_CITADEL_EARLY';
INSERT INTO Unit_AITypes(UnitType, UnitAIType)           SELECT 'UNIT_BARBARIAN_KING_BURH', UnitAIType    FROM Unit_AITypes        WHERE UnitType = 'UNIT_CITADEL_EARLY';
INSERT INTO Unit_FreePromotions(UnitType, PromotionType) SELECT 'UNIT_BARBARIAN_KING_BURH', PromotionType FROM Unit_FreePromotions WHERE UnitType = 'UNIT_CITADEL_EARLY';
INSERT INTO Unit_ClassUpgrades(UnitType, UnitClassType) VALUES ('UNIT_BARBARIAN_KING_BURH', 'UNITCLASS_CITADEL_EARLY');
INSERT INTO UnitGameplay2DScripts(UnitType, SelectionSound, FirstSelectionSound)
SELECT 'UNIT_BARBARIAN_KING_BURH', SelectionSound, FirstSelectionSound FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_CITADEL_EARLY';

-- Time 1 means that the burh is finished at once. Clearing the tile gives no production.
INSERT INTO Builds(Type, Description, Help, Time, ImprovementType, EntityEvent, OrderPriority, IconIndex, IconAtlas, ShowInPedia, ShowInTechTree, OutsideBorders, CooldownPromotionType, GarrisonUnitClassType)
SELECT 'BUILD_KING_BURH', 'TXT_KEY_BUILD_KING_BURH', 'TXT_KEY_BUILD_KING_BURH_HELP', 1, ImprovementType, EntityEvent, OrderPriority, IconIndex, IconAtlas, 0, 0, 1, 'PROMOTION_KING_BURH_COOLDOWN', 'UNITCLASS_BARBARIAN_KING_BURH'
FROM Builds WHERE Type = 'BUILD_CITADEL';
INSERT INTO BuildFeatures(BuildType, FeatureType, PrereqTech, Remove) SELECT 'BUILD_KING_BURH', FeatureType, PrereqTech, Remove FROM BuildFeatures WHERE BuildType = 'BUILD_CITADEL';
INSERT INTO Promotion_Builds(PromotionType, BuildType) VALUES ('PROMOTION_KING_ALFRED', 'BUILD_KING_BURH');

-- ==================== Civilopedia ====================
-- Articles about the kings, at the end of Game Concepts, Ruins and Barbarians, in this order. The numbers in their texts are those of
-- Settings.sql. They do not change with it.
CREATE TABLE BarbarianKingArticles(ID INTEGER PRIMARY KEY, Name TEXT);
INSERT INTO BarbarianKingArticles(ID, Name) VALUES
(1, 'KINGS'), (2, 'KINGS_RISE'), (3, 'KINGS_TRIBE'), (4, 'KINGS_CITIES'), (5, 'KINGS_RAGING'), (6, 'KINGS_DEFEATING');
INSERT INTO Concepts(Type, Topic, Description, Summary, AdvisorQuestion, Advisor, CivilopediaHeaderType)
SELECT 'CONCEPT_BARBARIAN_' || Name, 'TXT_KEY_TOPIC_BARBARIAN', 'TXT_KEY_CONCEPT_BARBARIAN_' || Name || '_DESCRIPTION', 'TXT_KEY_CONCEPT_BARBARIAN_' || Name || '_SUMMARY',
    'TXT_KEY_CONCEPT_BARBARIAN_' || Name || '_ADVISOR_QUESTION', 'MILITARY', 'HEADER_RUBARB'
FROM BarbarianKingArticles ORDER BY ID;
-- Every article is related to the others, and the first one also to the game's own article about barbarians, both ways
INSERT INTO Concepts_RelatedConcept(ConceptType, RelatedConcept)
SELECT 'CONCEPT_BARBARIAN_' || a.Name, 'CONCEPT_BARBARIAN_' || b.Name FROM BarbarianKingArticles a, BarbarianKingArticles b WHERE a.ID != b.ID ORDER BY a.ID, b.ID;
INSERT INTO Concepts_RelatedConcept(ConceptType, RelatedConcept) VALUES
('CONCEPT_BARBARIAN_KINGS', 'CONCEPT_BARBARIANS'), ('CONCEPT_BARBARIANS', 'CONCEPT_BARBARIAN_KINGS');
DROP TABLE BarbarianKingArticles;

-- ==================== Models ====================
-- The king stands at the head of his guards and falls last. His model has a single damage state.
-- Use the combat actions and weapons of the matching animation rig even when his guards fight differently.
CREATE TABLE BarbarianKingModels(King TEXT PRIMARY KEY, Model TEXT NOT NULL, Rig TEXT NOT NULL);
INSERT INTO BarbarianKingModels(King, Model, Rig) VALUES
('VERCINGETORIX', 'BK_Vercingetorix.fxsxml', 'ART_DEF_UNIT_MEMBER_U_ROMAN_LEGION'),
('FRITIGERN',     'BK_Fritigern.fxsxml',     'ART_DEF_UNIT_MEMBER_HORSEMAN'),
('THEODORIC',     'BK_Theodoric.fxsxml',     'ART_DEF_UNIT_MEMBER_U_ROMAN_LEGION'),
('ARMINIUS',      'BK_Arminius.fxsxml',      'ART_DEF_UNIT_MEMBER_HORSEMAN'),
('ROLLO',         'BK_Rollo.fxsxml',         'ART_DEF_UNIT_MEMBER_BARBARIAN_GALLEY'),
('ALFRED',        'BK_Alfred.fxsxml',        'ART_DEF_UNIT_MEMBER_U_ROMAN_LEGION'),
('GENSERIC',      'BK_Genseric.fxsxml',      'ART_DEF_UNIT_MEMBER_BARBARIAN_GALLEY'),
('MODU',          'BK_Modu.fxsxml',          'ART_DEF_UNIT_MEMBER_U_MONGOLIAN_KESHIK');

INSERT INTO ArtDefine_UnitInfos(Type, DamageStates, Formation)
SELECT 'ART_DEF_UNIT_BARBARIAN_KING_' || k.King, 1, a.Formation FROM BarbarianKingSetup k JOIN ArtDefine_UnitInfos a ON a.Type = k.Art;
INSERT INTO ArtDefine_UnitInfoMemberInfos(UnitInfoType, UnitMemberInfoType, NumMembers)
SELECT 'ART_DEF_UNIT_BARBARIAN_KING_' || King, 'ART_DEF_UNIT_MEMBER_BARBARIAN_KING_' || King, 1 FROM BarbarianKingSetup;
INSERT INTO ArtDefine_UnitInfoMemberInfos(UnitInfoType, UnitMemberInfoType, NumMembers)
SELECT 'ART_DEF_UNIT_BARBARIAN_KING_' || k.King, a.UnitMemberInfoType, k.Guards FROM BarbarianKingSetup k JOIN ArtDefine_UnitInfoMemberInfos a ON a.UnitInfoType = k.Art WHERE k.Guards > 0;
-- Alfred's archers shoot for him
INSERT INTO ArtDefine_UnitInfoMemberInfos(UnitInfoType, UnitMemberInfoType, NumMembers) VALUES
('ART_DEF_UNIT_BARBARIAN_KING_ALFRED', 'ART_DEF_UNIT_MEMBER_U_ENGLISH_LONGBOWMAN', 4);
INSERT INTO ArtDefine_UnitMemberInfos(Type, Scale, ZOffset, Domain, Model, MaterialTypeTag, MaterialTypeSoundOverrideTag)
SELECT 'ART_DEF_UNIT_MEMBER_BARBARIAN_KING_' || k.King, m.Scale * k.Size, m.ZOffset, m.Domain, r.Model, m.MaterialTypeTag, m.MaterialTypeSoundOverrideTag
FROM BarbarianKingSetup k JOIN BarbarianKingModels r ON r.King = k.King JOIN ArtDefine_UnitMemberInfos m ON m.Type = r.Rig;
INSERT INTO ArtDefine_UnitMemberCombats(UnitMemberType, EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax,
    TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack,
    HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance,
    OnlyTurnInMovementActions, RushAttackFormation, LastToDie)
SELECT 'ART_DEF_UNIT_MEMBER_BARBARIAN_KING_' || k.King, m.EnableActions, m.DisableActions, m.MoveRadius, m.ShortMoveRadius, m.ChargeRadius, m.AttackRadius, m.RangedAttackRadius, m.MoveRate, m.ShortMoveRate, m.TurnRateMin, m.TurnRateMax,
    m.TurnFacingRateMin, m.TurnFacingRateMax, m.RollRateMin, m.RollRateMax, m.PitchRateMin, m.PitchRateMax, m.LOSRadiusScale, m.TargetRadius, m.TargetHeight, m.HasShortRangedAttack, m.HasLongRangedAttack, m.HasLeftRightAttack,
    m.HasStationaryMelee, m.HasStationaryRangedAttack, m.HasRefaceAfterCombat, m.ReformBeforeCombat, m.HasIndependentWeaponFacing, m.HasOpponentTracking, m.HasCollisionAttack, m.AttackAltitude, m.AltitudeDecelerationDistance,
    m.OnlyTurnInMovementActions, m.RushAttackFormation, 1
FROM BarbarianKingModels k JOIN ArtDefine_UnitMemberCombats m ON m.UnitMemberType = k.Rig;
INSERT INTO ArtDefine_UnitMemberCombatWeapons(UnitMemberType, "Index", SubIndex, ID, VisKillStrengthMin, VisKillStrengthMax, ProjectileSpeed, ProjectileTurnRateMin, ProjectileTurnRateMax, HitEffect, HitEffectScale,
    HitRadius, ProjectileChildEffectScale, AreaDamageDelay, ContinuousFire, WaitForEffectCompletion, TargetGround, IsDropped, WeaponTypeTag, WeaponTypeSoundOverrideTag, MissTargetSlopRadius)
SELECT 'ART_DEF_UNIT_MEMBER_BARBARIAN_KING_' || k.King, m."Index", m.SubIndex, m.ID, m.VisKillStrengthMin, m.VisKillStrengthMax, m.ProjectileSpeed, m.ProjectileTurnRateMin, m.ProjectileTurnRateMax, m.HitEffect, m.HitEffectScale,
    m.HitRadius, m.ProjectileChildEffectScale, m.AreaDamageDelay, m.ContinuousFire, m.WaitForEffectCompletion, m.TargetGround, m.IsDropped, m.WeaponTypeTag, m.WeaponTypeSoundOverrideTag, m.MissTargetSlopRadius
FROM BarbarianKingModels k JOIN ArtDefine_UnitMemberCombatWeapons m ON m.UnitMemberType = k.Rig;
INSERT INTO ArtDefine_StrategicView(StrategicViewType, TileType, Asset)
SELECT 'ART_DEF_UNIT_BARBARIAN_KING_' || k.King, v.TileType, v.Asset FROM BarbarianKingSetup k JOIN ArtDefine_StrategicView v ON v.StrategicViewType = k.Art;

DROP TABLE BarbarianKingModels;
DROP TABLE BarbarianKingSetup;

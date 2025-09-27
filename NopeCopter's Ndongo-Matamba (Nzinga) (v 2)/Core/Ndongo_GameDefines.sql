--=======================================================================================================================
-- MASTER TABLES
--=======================================================================================================================
-------------------------------------------------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS CustomModOptions(Name Text, Value INTEGER, Class INTEGER, DbUpdates INTEGER);
CREATE TABLE IF NOT EXISTS JFD_GlobalUserSettings (Type text, Value integer default 1);
--=======================================================================================================================
-- GAME DEFINES
--=======================================================================================================================
------------------------------------------------------------------------------------------------------------------------
-- BuildingClasses
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO BuildingClasses
		(Type, 						DefaultBuilding, 		Description)
VALUES	('BUILDINGCLASS_NC_NDONGO',	'BUILDING_NC_NDONGO',	'TXT_KEY_BUILDING_NC_NDONGO');
--==========================================================================================================================	
-- BUILDINGS
--==========================================================================================================================	
--------------------------------------------------------------------------------------------------------------------------
-- Buildings
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Buildings 	
		(Type, 							BuildingClass, Cost, TrainedFreePromotion,	PrereqTech, FreeBuildingThisCity, GoldMaintenance, GreatWorkSlotType, GreatWorkCount, SpecialistCount, SpecialistType, Description,								Help,										Strategy,										Civilopedia,							  	ArtDefineTag, MinAreaSize, DisplayPosition, HurryCostModifier, ConquestProb, NeverCapture, FreeStartEra, IconAtlas,					PortraitIndex)
SELECT	'BUILDING_NC_NDONGO_KILOMBO',	BuildingClass, Cost, 'PROMOTION_COVER_1',	PrereqTech, FreeBuildingThisCity, GoldMaintenance, GreatWorkSlotType, GreatWorkCount, SpecialistCount, SpecialistType, 'TXT_KEY_BUILDING_NC_NDONGO_KILOMBO',	'TXT_KEY_BUILDING_NC_NDONGO_KILOMBO_HELP', 	'TXT_KEY_BUILDING_NC_NDONGO_KILOMBO_STRATEGY', 	'TXT_KEY_BUILDING_NC_NDONGO_KILOMBO_TEXT',  ArtDefineTag, MinAreaSize, DisplayPosition, HurryCostModifier, ConquestProb, NeverCapture, FreeStartEra, 'NC_NDONGO_ICON_ATLAS',	3
FROM Buildings WHERE Type = 'BUILDING_BARRACKS';
--------------------------------------------------------------------------------------------------------------------------
-- Building_YieldChanges
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Building_YieldChanges 		
		(BuildingType, 					YieldType, Yield)
SELECT	'BUILDING_NC_NDONGO_KILOMBO',	YieldType, Yield
FROM Building_YieldChanges WHERE BuildingType = 'BUILDING_BARRACKS';
--------------------------------------------------------------------------------------------------------------------------
-- Building_YieldModifiers
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Building_YieldModifiers 		
		(BuildingType, 					YieldType, Yield)
SELECT	'BUILDING_NC_NDONGO_KILOMBO',	YieldType, Yield
FROM Building_YieldModifiers WHERE BuildingType = 'BUILDING_BARRACKS';
--------------------------------------------------------------------------------------------------------------------------
-- Building_FeatureYieldChanges
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Building_FeatureYieldChanges 		
		(BuildingType, 					FeatureType, YieldType, Yield)
SELECT	'BUILDING_NC_NDONGO_KILOMBO',	FeatureType, YieldType, Yield
FROM Building_FeatureYieldChanges WHERE BuildingType = 'BUILDING_BARRACKS';
--------------------------------------------------------------------------------------------------------------------------
-- Building_ResourceYieldChanges
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Building_ResourceYieldChanges 		
		(BuildingType, 					ResourceType, YieldType, Yield)
SELECT	'BUILDING_NC_NDONGO_KILOMBO',	ResourceType, YieldType, Yield
FROM Building_ResourceYieldChanges WHERE BuildingType = 'BUILDING_BARRACKS';
--------------------------------------------------------------------------------------------------------------------------
-- Building_Flavors
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Building_Flavors 		
		(BuildingType, 					FlavorType, Flavor)
SELECT	'BUILDING_NC_NDONGO_KILOMBO',	FlavorType, Flavor
FROM Building_Flavors WHERE BuildingType = 'BUILDING_BARRACKS';

 INSERT INTO Building_Flavors 		
		(BuildingType, 					FlavorType, 				 Flavor)
 VALUES	('BUILDING_NC_NDONGO_KILOMBO',	'FLAVOR_MILITARY_TRAINING',  20);
--==========================================================================================================================
-- UNITS
--==========================================================================================================================
--------------------------------------------------------------------------------------------------------------------------
-- Units
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Units 	
		(Type, 					Class,	CombatClass, 		Cost, PrereqTech,	Combat,   RangedCombat, Range, FaithCost, RequiresFaithPurchaseEnabled, Moves, CivilianAttackPriority, Special, Domain, DefaultUnitAI,	Description, 				 	Help, 							  		Strategy, 									Civilopedia, 							ShowInPedia, Pillage, OneShotTourism, OneShotTourismPercentOthers, AdvancedStartCost, WorkRate, ObsoleteTech, MilitarySupport, MilitaryProduction, IgnoreBuildingDefense, Mechanized, CombatLimit,  GoldenAgeTurns,  XPValueAttack, XPValueDefense, Conscription, MoveRate, UnitArtInfo, 					UnitFlagAtlas, 					UnitFlagIconOffset,		IconAtlas,				PortraitIndex)
SELECT	'UNIT_NC_NDONGO_POMBO',	Class,	'UNITCOMBAT_MELEE', Cost, PrereqTech,	Combat-4, RangedCombat, Range, FaithCost, RequiresFaithPurchaseEnabled, Moves, CivilianAttackPriority, Special, Domain, DefaultUnitAI,	'TXT_KEY_UNIT_NC_NDONGO_POMBO', 'TXT_KEY_UNIT_NC_NDONGO_POMBO_HELP',	'TXT_KEY_UNIT_NC_NDONGO_POMBO_STRATEGY',	'TXT_KEY_UNIT_NC_NDONGO_POMBO_TEXT',	ShowInPedia, Pillage, OneShotTourism, OneShotTourismPercentOthers, AdvancedStartCost, WorkRate, ObsoleteTech, MilitarySupport, MilitaryProduction, IgnoreBuildingDefense, Mechanized, CombatLimit,  GoldenAgeTurns,  XPValueAttack, XPValueDefense, Conscription, MoveRate, 'ART_DEF_UNIT_NC_NDONGO_POMBO',	'NC_NDONGO_UNIT_FLAG_ATLAS',	0,						'NC_NDONGO_ICON_ATLAS',	2
FROM Units WHERE Type = 'UNIT_KNIGHT';  
--------------------------------------------------------------------------------------------------------------------------
-- UnitGameplay2DScripts
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO UnitGameplay2DScripts 	
		(UnitType, 					SelectionSound, FirstSelectionSound)
SELECT	'UNIT_NC_NDONGO_POMBO',		SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_PIKEMAN';
--------------------------------------------------------------------------------------------------------------------------
-- Unit_AITypes
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Unit_AITypes 	
		(UnitType, 					UnitAIType)
SELECT	'UNIT_NC_NDONGO_POMBO',		UnitAIType
FROM Unit_AITypes WHERE UnitType = 'UNIT_KNIGHT';
--------------------------------------------------------------------------------------------------------------------------
-- Unit_Flavors
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Unit_Flavors 	
		(UnitType, 					FlavorType, Flavor)
SELECT	'UNIT_NC_NDONGO_POMBO',		FlavorType, Flavor
FROM Unit_Flavors WHERE UnitType = 'UNIT_KNIGHT';
------------------------------------------------------------------------------------------------------------------------
-- Unit_ClassUpgrades
------------------------------------------------------------------------------------------------------------------------
INSERT INTO Unit_ClassUpgrades 	
		(UnitType, 					UnitClassType)
SELECT	'UNIT_NC_NDONGO_POMBO',		UnitClassType
FROM Unit_ClassUpgrades WHERE UnitType = 'UNIT_KNIGHT';
--------------------------------------------------------------------------------------------------------------------------
-- Unit_FreePromotions
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Unit_FreePromotions 		
		(UnitType, 					PromotionType)
SELECT	'UNIT_NC_NDONGO_POMBO',		PromotionType
FROM Unit_FreePromotions WHERE UnitType = 'UNIT_KNIGHT';

INSERT INTO Unit_FreePromotions 		
		(UnitType, 					PromotionType)
VALUES	('UNIT_NC_NDONGO_POMBO',	'PROMOTION_STRONGER_VS_DAMAGED'),
		('UNIT_NC_NDONGO_POMBO',	'PROMOTION_NC_NDONGO_DOUBLE_MOVES'),
		('UNIT_NC_NDONGO_POMBO',	'PROMOTION_NC_NDONGO_POMBO');
--==========================================================================================================================	
-- LEADERS
--==========================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- Leaders
--------------------------------------------------------------------------------------------------------------------------			
INSERT INTO Leaders 
		(Type, 					Description, 				Civilopedia, 						CivilopediaTag, 						   ArtDefineTag, 					VictoryCompetitiveness, WonderCompetitiveness,  MinorCivCompetitiveness, 		Boldness, 	DiploBalance, 	WarmongerHate, 	DenounceWillingness, 	DoFWillingness, Loyalty, 	Neediness, 	Forgiveness, 	Chattiness, Meanness, 	IconAtlas, 					PortraitIndex)
VALUES	('LEADER_NC_NDONGO', 	'TXT_KEY_LEADER_NC_NDONGO',	'TXT_KEY_LEADER_NC_NDONGO_PEDIA',	'TXT_KEY_CIVILOPEDIA_LEADERS_NC_NDONGO',   'Ndongo_Leader_Scene_Mod.xml',   7, 					    3, 						11, 							11, 			7, 				2, 				5, 						5, 				3, 			3, 			2, 				2, 			6, 			'NC_NDONGO_ICON_ATLAS', 	1);
--------------------------------------------------------------------------------------------------------------------------		
-- Leader_MajorCivApproachBiases
--------------------------------------------------------------------------------------------------------------------------						
INSERT INTO Leader_MajorCivApproachBiases 
		(LeaderType, 			MajorCivApproachType, 				Bias)
VALUES	('LEADER_NC_NDONGO', 	'MAJOR_CIV_APPROACH_WAR', 			7),
		('LEADER_NC_NDONGO', 	'MAJOR_CIV_APPROACH_HOSTILE', 		4),
		('LEADER_NC_NDONGO', 	'MAJOR_CIV_APPROACH_DECEPTIVE', 	4),
		('LEADER_NC_NDONGO', 	'MAJOR_CIV_APPROACH_GUARDED', 		7),
		('LEADER_NC_NDONGO', 	'MAJOR_CIV_APPROACH_AFRAID', 		1),
		('LEADER_NC_NDONGO', 	'MAJOR_CIV_APPROACH_FRIENDLY', 		6),
		('LEADER_NC_NDONGO', 	'MAJOR_CIV_APPROACH_NEUTRAL', 		4);
--------------------------------------------------------------------------------------------------------------------------	
-- Leader_MajorCivApproachBiases
--------------------------------------------------------------------------------------------------------------------------							
INSERT INTO Leader_MinorCivApproachBiases 
		(LeaderType, 			MinorCivApproachType, 				Bias)
VALUES	('LEADER_NC_NDONGO', 	'MINOR_CIV_APPROACH_IGNORE', 		1),
		('LEADER_NC_NDONGO', 	'MINOR_CIV_APPROACH_FRIENDLY', 		7),
		('LEADER_NC_NDONGO', 	'MINOR_CIV_APPROACH_PROTECTIVE', 	9),
		('LEADER_NC_NDONGO', 	'MINOR_CIV_APPROACH_CONQUEST', 		5),
		('LEADER_NC_NDONGO', 	'MINOR_CIV_APPROACH_BULLY', 		3);
--------------------------------------------------------------------------------------------------------------------------	
-- Leader_Flavors
--------------------------------------------------------------------------------------------------------------------------							
INSERT INTO Leader_Flavors 
		(LeaderType, 			FlavorType, 						Flavor)
VALUES	('LEADER_NC_NDONGO', 	'FLAVOR_OFFENSE', 					7),
		('LEADER_NC_NDONGO', 	'FLAVOR_DEFENSE', 					8),
		('LEADER_NC_NDONGO', 	'FLAVOR_CITY_DEFENSE', 				5),
		('LEADER_NC_NDONGO', 	'FLAVOR_MILITARY_TRAINING', 		8),
		('LEADER_NC_NDONGO', 	'FLAVOR_RECON', 					6),
		('LEADER_NC_NDONGO', 	'FLAVOR_RANGED', 					9),
		('LEADER_NC_NDONGO', 	'FLAVOR_MOBILE', 					8),
		('LEADER_NC_NDONGO', 	'FLAVOR_NAVAL', 					2),
		('LEADER_NC_NDONGO', 	'FLAVOR_NAVAL_RECON', 				3),
		('LEADER_NC_NDONGO', 	'FLAVOR_NAVAL_GROWTH', 				2),
		('LEADER_NC_NDONGO', 	'FLAVOR_NAVAL_TILE_IMPROVEMENT', 	2),
		('LEADER_NC_NDONGO', 	'FLAVOR_AIR', 						2),
		('LEADER_NC_NDONGO', 	'FLAVOR_EXPANSION', 				6),
		('LEADER_NC_NDONGO', 	'FLAVOR_GROWTH', 					6),
		('LEADER_NC_NDONGO', 	'FLAVOR_TILE_IMPROVEMENT', 			2),
		('LEADER_NC_NDONGO', 	'FLAVOR_INFRASTRUCTURE', 			4),
		('LEADER_NC_NDONGO', 	'FLAVOR_PRODUCTION', 				6),
		('LEADER_NC_NDONGO', 	'FLAVOR_GOLD', 						5),
		('LEADER_NC_NDONGO', 	'FLAVOR_SCIENCE', 					4),
		('LEADER_NC_NDONGO', 	'FLAVOR_CULTURE', 					6),
		('LEADER_NC_NDONGO', 	'FLAVOR_HAPPINESS', 				5),
		('LEADER_NC_NDONGO', 	'FLAVOR_GREAT_PEOPLE', 				5),
		('LEADER_NC_NDONGO', 	'FLAVOR_WONDER', 					3),
		('LEADER_NC_NDONGO', 	'FLAVOR_RELIGION', 					5),
		('LEADER_NC_NDONGO', 	'FLAVOR_DIPLOMACY', 				10),
		('LEADER_NC_NDONGO', 	'FLAVOR_SPACESHIP', 				2),
		('LEADER_NC_NDONGO', 	'FLAVOR_WATER_CONNECTION', 			3),
		('LEADER_NC_NDONGO', 	'FLAVOR_NUKE', 						3),
		('LEADER_NC_NDONGO', 	'FLAVOR_USE_NUKE', 					3),
		('LEADER_NC_NDONGO', 	'FLAVOR_ESPIONAGE', 				5),
		('LEADER_NC_NDONGO', 	'FLAVOR_AIRLIFT', 					4),
		('LEADER_NC_NDONGO', 	'FLAVOR_I_TRADE_DESTINATION', 		7),
		('LEADER_NC_NDONGO', 	'FLAVOR_I_TRADE_ORIGIN', 			5),
		('LEADER_NC_NDONGO', 	'FLAVOR_I_SEA_TRADE_ROUTE', 		6),
		('LEADER_NC_NDONGO', 	'FLAVOR_I_LAND_TRADE_ROUTE', 		6),
		('LEADER_NC_NDONGO', 	'FLAVOR_ARCHAEOLOGY', 				3),
		('LEADER_NC_NDONGO', 	'FLAVOR_AIR_CARRIER', 				4);
--------------------------------------------------------------------------------------------------------------------------	
-- Leader_Traits
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Leader_Traits 
		(LeaderType, 			TraitType)
VALUES	('LEADER_NC_NDONGO', 	'TRAIT_NC_NDONGO');
--==========================================================================================================================	
-- TRAITS
--==========================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- Traits
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Traits 
		(Type, 					Description, 				 ShortDescription)
VALUES	('TRAIT_NC_NDONGO', 	'TXT_KEY_TRAIT_NC_NDONGO',	 'TXT_KEY_TRAIT_NC_NDONGO_SHORT');
--------------------------------------------------------------------------------------------------------------------------
-- UnitPromotions
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO UnitPromotions 
		(Type, 									Description, 									Help, 												Sound, 			 	CannotBeChosen, PortraitIndex,  IconAtlas, 			PediaType, 			PediaEntry)
VALUES	('PROMOTION_NC_NDONGO_POMBO',			'TXT_KEY_PROMOTION_NC_NDONGO_POMBO',			'TXT_KEY_PROMOTION_NC_NDONGO_POMBO_HELP',	 		'AS2D_IF_LEVELUP',  1, 			  	59, 			'ABILITY_ATLAS', 	'PEDIA_ATTRIBUTES', 'TXT_KEY_PROMOTION_NC_NDONGO_POMBO'),
		('PROMOTION_NC_NDONGO_DOUBLE_MOVES', 	'TXT_KEY_PROMOTION_NC_NDONGO_DOUBLE_MOVES',     'TXT_KEY_PROMOTION_NC_NDONGO_DOUBLE_MOVES_HELP',    'AS2D_IF_LEVELUP',  1,				56,            	'PROMOTION_ATLAS',  'PEDIA_ATTRIBUTES',	'TXT_KEY_PROMOTION_NC_NDONGO_DOUBLE_MOVES'),
		('PROMOTION_NC_NDONGO_KILOMBO_MARKER',	'TXT_KEY_PROMOTION_NC_NDONGO_KILOMBO_MARKER',	'TXT_KEY_PROMOTION_NC_NDONGO_KILOMBO_MARKER_HELP',	'AS2D_IF_LEVELUP',  1, 			  	59, 			'ABILITY_ATLAS', 	'PEDIA_ATTRIBUTES', 'TXT_KEY_PROMOTION_NC_NDONGO_KILOMBO_MARKER');
-----------------
-- UnitPromotions_Features
-----------------
INSERT INTO UnitPromotions_Features
(PromotionType,										FeatureType,		 DoubleMove)
VALUES    ('PROMOTION_NC_NDONGO_DOUBLE_MOVES', 		'FEATURE_JUNGLE',    1);
--==========================================================================================================================	
-- DIPLOMACY
--==========================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- Diplomacy_Responses
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Diplomacy_Responses																												 
		(LeaderType, 			ResponseType, 								Response, 													Bias)
VALUES 	('LEADER_NC_NDONGO', 	'RESPONSE_AI_DOF_BACKSTAB', 				'TXT_KEY_LEADER_NC_NDONGO_DENOUNCE_FRIEND%', 				500),
		('LEADER_NC_NDONGO', 	'RESPONSE_ATTACKED_HOSTILE', 				'TXT_KEY_LEADER_NC_NDONGO_ATTACKED_HOSTILE%', 				500),
		('LEADER_NC_NDONGO', 	'RESPONSE_DEFEATED', 						'TXT_KEY_LEADER_NC_NDONGO_DEFEATED%', 						500),
		('LEADER_NC_NDONGO', 	'RESPONSE_DOW_GENERIC', 					'TXT_KEY_LEADER_NC_NDONGO_DOW_GENERIC%', 					500),
		('LEADER_NC_NDONGO', 	'RESPONSE_FIRST_GREETING', 					'TXT_KEY_LEADER_NC_NDONGO_FIRSTGREETING%', 					500),
		('LEADER_NC_NDONGO', 	'RESPONSE_RESPONSE_TO_BEING_DENOUNCED', 	'TXT_KEY_LEADER_NC_NDONGO_RESPONSE_TO_BEING_DENOUNCED%',   	500),
		('LEADER_NC_NDONGO', 	'RESPONSE_WORK_AGAINST_SOMEONE', 			'TXT_KEY_LEADER_NC_NDONGO_DENOUNCE%', 						500),
		('LEADER_NC_NDONGO', 	'RESPONSE_WORK_WITH_US', 					'TXT_KEY_LEADER_NC_NDONGO_DEC_FRIENDSHIP%', 				500);
--==========================================================================================================================	
-- CIVILIZATIONS
--==========================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- Civilizations
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Civilizations 	
		(Type, 						DerivativeCiv,						Description,					ShortDescription,					  Adjective,						   Civilopedia, 					CivilopediaTag, 			DefaultPlayerColor,			ArtDefineTag, ArtStyleType, ArtStyleSuffix, ArtStylePrefix, IconAtlas,				PortraitIndex,	AlphaIconAtlas,				SoundtrackTag,  MapImage, 		DawnOfManQuote, 					DawnOfManImage)
SELECT	'CIVILIZATION_NC_NDONGO',	'TXT_KEY_CIV_TAL_NC_NDONGO_DESC',	'TXT_KEY_CIV_NC_NDONGO_DESC',   'TXT_KEY_CIV_NC_NDONGO_SHORT_DESC',	  'TXT_KEY_CIV_NC_NDONGO_ADJECTIVE',   'TXT_KEY_CIV5_NC_NDONGO_TEXT_1',	'TXT_KEY_CIV5_NC_NDONGO',	'PLAYERCOLOR_NC_NDONGO',	ArtDefineTag, ArtStyleType, ArtStyleSuffix, ArtStylePrefix, 'NC_NDONGO_ICON_ATLAS',	0,				'NC_NDONGO_ALPHA_ATLAS',	'Ethiopia', 	'Ndongo.dds',	'TXT_KEY_CIV5_DAWN_NC_NDONGO_TEXT',	'ndomgo.dds'
FROM Civilizations WHERE Type = 'CIVILIZATION_ETHIOPIA';
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_CityNames
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Civilization_CityNames 
		(CivilizationType, 			CityName)
VALUES	('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_01'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_02'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_03'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_04'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_05'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_06'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_07'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_08'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_09'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_10'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_11'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_12'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_13'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_14'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_15'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_16'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_17'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_18'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_19'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_20'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_21'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_22'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_23'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_24'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_25'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_26'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_27'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_28'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_29'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_30'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_31'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_32'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_33'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_34'),
		('CIVILIZATION_NC_NDONGO',  'TXT_KEY_CITY_NAME_NC_NDONGO_35');
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_FreeBuildingClasses
--------------------------------------------------------------------------------------------------------------------------			
INSERT INTO Civilization_FreeBuildingClasses 
		(CivilizationType, 				BuildingClassType)
SELECT	'CIVILIZATION_NC_NDONGO', 		BuildingClassType
FROM Civilization_FreeBuildingClasses WHERE CivilizationType = 'CIVILIZATION_ETHIOPIA';
--------------------------------------------------------------------------------------------------------------------------		
-- Civilization_FreeTechs
--------------------------------------------------------------------------------------------------------------------------			
INSERT INTO Civilization_FreeTechs 
		(CivilizationType, 				TechType)
SELECT	'CIVILIZATION_NC_NDONGO',		TechType
FROM Civilization_FreeTechs WHERE CivilizationType = 'CIVILIZATION_ETHIOPIA';
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_FreeUnits
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Civilization_FreeUnits 
		(CivilizationType, 				UnitClassType, Count, UnitAIType)
SELECT	'CIVILIZATION_NC_NDONGO',		UnitClassType, Count, UnitAIType
FROM Civilization_FreeUnits WHERE CivilizationType = 'CIVILIZATION_ETHIOPIA';
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_Leaders
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Civilization_Leaders 
		(CivilizationType, 				LeaderheadType)
VALUES	('CIVILIZATION_NC_NDONGO',		'LEADER_NC_NDONGO');
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_UnitClassOverrides 
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Civilization_UnitClassOverrides 
		(CivilizationType, 				UnitClassType, 			UnitType)
VALUES	('CIVILIZATION_NC_NDONGO',		'UNITCLASS_KNIGHT',		'UNIT_NC_NDONGO_POMBO');
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_BuildingClassOverrides 
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Civilization_BuildingClassOverrides 
		(CivilizationType, 				BuildingClassType, 			 BuildingType)
VALUES	('CIVILIZATION_NC_NDONGO',		'BUILDINGCLASS_BARRACKS',	 'BUILDING_NC_NDONGO_KILOMBO');
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_Religions
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Civilization_Religions 
		(CivilizationType, 				ReligionType)
VALUES	('CIVILIZATION_NC_NDONGO',		'RELIGION_CHRISTIANITY');	
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_SpyNames
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Civilization_SpyNames 
		(CivilizationType, 				SpyName)
VALUES	('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_0'),	
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_1'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_2'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_3'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_4'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_5'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_6'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_7'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_8'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_9'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_10'),
		('CIVILIZATION_NC_NDONGO',		'TXT_KEY_SPY_NAME_NC_NDONGO_11');
--------------------------------------------------------------------------------------------------------------------------	
-- Civilization_Start_Region_Priority
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Civilization_Start_Region_Priority
		(CivilizationType, 				RegionType)
VALUES	('CIVILIZATION_NC_NDONGO',		'REGION_JUNGLE');	
--==========================================================================================================================
--==========================================================================================================================

--==========================================================================================================================
-- ART DEFINES
--==========================================================================================================================	
--------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_StrategicView
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_StrategicView 
		(StrategicViewType, 				TileType,	Asset)
VALUES	('ART_DEF_UNIT_NC_NDONGO_POMBO',	'Unit', 	'sv_Pombo_Kongo_Mod.dds');
--------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitInfos
--------------------------------------------------------------------------------------------------------------------------			
INSERT INTO ArtDefine_UnitInfos 
		(Type, 								DamageStates,	Formation)
SELECT	'ART_DEF_UNIT_NC_NDONGO_POMBO',		DamageStates, 	Formation
FROM ArtDefine_UnitInfos WHERE Type = 'ART_DEF_UNIT_PIKEMAN';	
--------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitInfoMemberInfos
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_UnitInfoMemberInfos 	
		(UnitInfoType,						UnitMemberInfoType,							NumMembers)
SELECT	'ART_DEF_UNIT_NC_NDONGO_POMBO', 	'ART_DEF_UNIT_MEMBER_NC_NDONGO_POMBO',		NumMembers
FROM ArtDefine_UnitInfoMemberInfos WHERE UnitInfoType = 'ART_DEF_UNIT_PIKEMAN';
--------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitMemberCombats
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_UnitMemberCombats 
		(UnitMemberType,						EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax, TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack, HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance, OnlyTurnInMovementActions, RushAttackFormation)
SELECT	'ART_DEF_UNIT_MEMBER_NC_NDONGO_POMBO',	EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax, TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack, HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance, OnlyTurnInMovementActions, RushAttackFormation
FROM ArtDefine_UnitMemberCombats WHERE UnitMemberType = 'ART_DEF_UNIT_MEMBER_PIKEMAN';
--------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitMemberCombatWeapons
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_UnitMemberCombatWeapons	
		(UnitMemberType,						"Index", SubIndex, ID, VisKillStrengthMin, VisKillStrengthMax, ProjectileSpeed, ProjectileTurnRateMin, ProjectileTurnRateMax, HitEffect, HitEffectScale, HitRadius, ProjectileChildEffectScale, AreaDamageDelay, ContinuousFire, WaitForEffectCompletion, TargetGround, IsDropped, WeaponTypeTag, WeaponTypeSoundOverrideTag)
SELECT	'ART_DEF_UNIT_MEMBER_NC_NDONGO_POMBO',	"Index", SubIndex, ID, VisKillStrengthMin, VisKillStrengthMax, ProjectileSpeed, ProjectileTurnRateMin, ProjectileTurnRateMax, HitEffect, HitEffectScale, HitRadius, ProjectileChildEffectScale, AreaDamageDelay, ContinuousFire, WaitForEffectCompletion, TargetGround, IsDropped, WeaponTypeTag, WeaponTypeSoundOverrideTag
FROM ArtDefine_UnitMemberCombatWeapons WHERE UnitMemberType = 'ART_DEF_UNIT_MEMBER_PIKEMAN';
--------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitMemberInfos
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_UnitMemberInfos 	
		(Type, 									Scale,	ZOffset, Domain, Model, 					 MaterialTypeTag, MaterialTypeSoundOverrideTag)
SELECT	'ART_DEF_UNIT_MEMBER_NC_NDONGO_POMBO',	Scale,	ZOffset, Domain, 'EthiopiaSpearman.fxsxml',  MaterialTypeTag, MaterialTypeSoundOverrideTag
FROM ArtDefine_UnitMemberInfos WHERE Type = 'ART_DEF_UNIT_MEMBER_PIKEMAN';	
--==========================================================================================================================
-- AUDIO
--==========================================================================================================================	
--------------------------------------------------------------------------------------------------------------------------
-- Audio_Sounds
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Audio_Sounds 
		(SoundID, 								Filename, 					LoadType)
VALUES	('SND_LEADER_MUSIC_NC_NDONGO_PEACE',	'Nzinga_Peace',	'DynamicResident'),
		('SND_LEADER_MUSIC_NC_NDONGO_WAR',		'Nzinga_War', 	'DynamicResident');		
--------------------------------------------------------------------------------------------------------------------------
-- Audio_2DSounds
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Audio_2DSounds 
		(ScriptID, 								SoundID, 							SoundType, 		TaperSoundtrackVolume,	MinVolume, 	MaxVolume,  IsMusic, Looping)
VALUES	('AS2D_LEADER_MUSIC_NC_NDONGO_PEACE',	'SND_LEADER_MUSIC_NC_NDONGO_PEACE',	'GAME_MUSIC', 	-1.0,					45, 		45, 		1, 		 0),
		('AS2D_LEADER_MUSIC_NC_NDONGO_WAR', 	'SND_LEADER_MUSIC_NC_NDONGO_WAR', 	'GAME_MUSIC', 	-1.0,					45, 		45, 		1,		 0);
--==========================================================================================================================
-- COLOURS
--==========================================================================================================================	
--------------------------------------------------------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Colors 
		(Type, 									Red, 	Green, 	Blue, 	Alpha)
VALUES	('COLOR_PLAYER_NC_NDONGO_ICON', 		0.929,	0.922,	0.824,	1),
		('COLOR_PLAYER_NC_NDONGO_BACKGROUND',	0.718,	0.106,	0.118,	1);
--------------------------------------------------------------------------------------------------------------------------
-- PlayerColors
--------------------------------------------------------------------------------------------------------------------------			
INSERT INTO PlayerColors 
		(Type, 						PrimaryColor, 						SecondaryColor, 						TextColor)
VALUES	('PLAYERCOLOR_NC_NDONGO',	'COLOR_PLAYER_NC_NDONGO_ICON',		'COLOR_PLAYER_NC_NDONGO_BACKGROUND',	'COLOR_PLAYER_WHITE_TEXT');
--==========================================================================================================================
-- ICON ATLASES
--==========================================================================================================================	
--------------------------------------------------------------------------------------------------------------------------
-- IconTextureAtlases
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO IconTextureAtlases 
		(Atlas, 						IconSize, 	Filename, 							IconsPerRow, 	IconsPerColumn)
VALUES	('NC_NDONGO_ALPHA_ATLAS', 		128, 		'NC_Ndongo_AlphaAtlas_128.dds',		1,				1),
		('NC_NDONGO_ALPHA_ATLAS', 		80, 		'NC_Ndongo_AlphaAtlas_80.dds',		1, 				1),
		('NC_NDONGO_ALPHA_ATLAS', 		64, 		'NC_Ndongo_AlphaAtlas_64.dds',		1, 				1),
		('NC_NDONGO_ALPHA_ATLAS', 		48, 		'NC_Ndongo_AlphaAtlas_48.dds',		1, 				1),
		('NC_NDONGO_ALPHA_ATLAS', 		45, 		'NC_Ndongo_AlphaAtlas_45.dds',		1, 				1),
		('NC_NDONGO_ALPHA_ATLAS', 		32, 		'NC_Ndongo_AlphaAtlas_32.dds',		1, 				1),
		('NC_NDONGO_ALPHA_ATLAS', 		24, 		'NC_Ndongo_AlphaAtlas_24.dds',		1, 				1),
		('NC_NDONGO_ALPHA_ATLAS', 		16, 		'NC_Ndongo_AlphaAtlas_16.dds',		1, 				1),
		('NC_NDONGO_ICON_ATLAS', 		256, 		'NC_Ndongo_IconAtlas256.dds',		8, 				1),
		('NC_NDONGO_ICON_ATLAS', 		128, 		'NC_Ndongo_IconAtlas128.dds',		8, 				1),
		('NC_NDONGO_ICON_ATLAS', 		80, 		'NC_Ndongo_IconAtlas80.dds',		8, 				1),
		('NC_NDONGO_ICON_ATLAS', 		64, 		'NC_Ndongo_IconAtlas64.dds',		8, 				1),
		('NC_NDONGO_ICON_ATLAS', 		45, 		'NC_Ndongo_IconAtlas45.dds',		8, 				1),
		('NC_NDONGO_ICON_ATLAS', 		32, 		'NC_Ndongo_IconAtlas32.dds',		8, 				1),
		('NC_NDONGO_PROMOTION_ATLAS',	256, 	    'Tomatekh_PromotionAtlas_256.dds',	2, 				1),
		('NC_NDONGO_PROMOTION_ATLAS',	64, 	    'Tomatekh_PromotionAtlas_64.dds',	2, 				1),
		('NC_NDONGO_PROMOTION_ATLAS',	45, 	    'Tomatekh_PromotionAtlas_45.dds',	2, 				1),
		('NC_NDONGO_PROMOTION_ATLAS',	32, 	    'Tomatekh_PromotionAtlas_32.dds',	2, 				1),
		('NC_NDONGO_UNIT_FLAG_ATLAS',	32, 		'PomboAlphaAtlas.dds',				1, 				1);
--==========================================================================================================================	
--==========================================================================================================================	

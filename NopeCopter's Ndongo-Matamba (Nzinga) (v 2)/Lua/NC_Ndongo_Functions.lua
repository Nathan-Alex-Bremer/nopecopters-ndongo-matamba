-- ======================== --
-- TABLESAVERLOADER SUPPORT --
-- ======================== --

-- Just stealing the includes from the code I'm referencing to be safe
include("FLuaVector.lua")
include("IconSupport")
include("PlotIterators.lua")
include("Nope_Kilombo_GlobalDefines.lua");
include("TableSaverLoader016.lua");

tableRoot = Nope_Kilombo
tableName = "Nope_Kilombo"

include("Nope_Kilombo_TSLSerializerV3.lua");

TableLoad(tableRoot, tableName)

function OnModLoaded() 
	local bNewGame = not TableLoad(tableRoot, tableName)
	TableSave(tableRoot, tableName)
end
OnModLoaded()

if not KilomboStartingUnitXP[0] then
	for playerID, pPlayer in pairs(Players) do
		KilomboStartingUnitXP[playerID] = {}
	end
end

--==========================================================================================================================
-- GLOBALS
--==========================================================================================================================
----------------------------------------------------------------------------------------------------------------------------
				
local Players 			= Players
-- local HexToWorld 		= HexToWorld
-- local ToHexFromGrid 	= ToHexFromGrid
local Teams 			= Teams

local activePlayerID	= Game.GetActivePlayer()
local activePlayer		= Players[activePlayerID]
local activeTeamID		= activePlayer:GetTeam()
local activeTeam		= Teams[activeTeamID]

local defineMaxMajorCivs = GameDefines["MAX_MAJOR_CIVS"]
local defineMaxMinorCivs = GameDefines["MAX_MINOR_CIVS"]

------------------------------------------------------------------------------------------------------------------------
-- CORE UTILITIES
------------------------------------------------------------------------------------------------------------------------
--HasTrait -- This is only used for IsTraitActive
function HasTrait(player, traitID)
	if Player.HasTrait then 
		return player:HasTrait(traitID)
	else
		local leaderType = GameInfo.Leaders[player:GetLeaderType()].Type
		local traitType  = GameInfo.Traits[traitID].Type
		for row in GameInfo.Leader_Traits("LeaderType = '" .. leaderType .. "' AND TraitType = '" .. traitType .. "'") do
			return true
		end
	end
	return false
end

--------------------------------------------------------------------------------------------------------------------------
-- UNIQUE UTILS
--------------------------------------------------------------------------------------------------------------------------
--JFD_IsInCityStateBorders
function JFD_IsInCityStateBorders(unit)
	local plot = unit:GetPlot()
	if plot:GetOwner() > -1 then
		return Players[plot:GetOwner()]:IsMinorCiv()
	end
	return false
end
----------------------------------------------------------------------------------------------------------------------------
--IsTraitActive -- Am I using this?
local slotComputerID = SlotStatus["SS_COMPUTER"]
local slotTakenID = SlotStatus["SS_TAKEN"]
function IsTraitActive(traitID)
	for slotID = 0, defineMaxMajorCivs-1, 1 do
		local slotPlayer = Players[slotID]
		local slotStatus = PreGame.GetSlotStatus(slotID)
		if (slotStatus == slotTakenID or slotStatus == slotComputerID) then
			if HasTrait(slotPlayer, traitID) then
				return true
			end
		end
	end
	return false
end
-- JFD_IsCivilisationActive
function JFD_IsCivilisationActive(civilisationID)
	--print("jfd is civ active")
	for iSlot = 0, defineMaxMajorCivs-1, 1 do
		local slotStatus = PreGame.GetSlotStatus(iSlot)
		if (slotStatus == SlotStatus["SS_TAKEN"] or slotStatus == SlotStatus["SS_COMPUTER"]) then
			if PreGame.GetCivilization(iSlot) == civilisationID then
				--print("jfd is true")
				return true
			end
		end
	end
	return false
end
-- JFD_GetRandom -- I don't think this is getting used
function JFD_GetRandom(lower, upper)
    return Game.Rand((upper + 1) - lower, "") + lower
end

--==========================================================================================================================
-- GLOBALS
--==========================================================================================================================
local civilizationID			= GameInfoTypes["CIVILIZATION_NC_NDONGO"]
local unitPomboID				= GameInfoTypes["UNIT_NC_NDONGO_POMBO"] -- I don't think I'm using this?
local buildingKilomboID			= GameInfoTypes["BUILDING_NC_NDONGO_KILOMBO"] -- I don't think I'm using this?
local traitNzingaID				= GameInfoTypes["TRAIT_NC_NDONGO"]
local isNzingaActive			= JFD_IsCivilisationActive(civilizationID)
local isNzingaActivePlayer		= activePlayer:GetCivilizationType() == civilizationID

local iInfluenceChangeAmount = -2

local DEAL = UI.GetScratchDeal() -- Should only need one definition

-- ================================== --
-- UA: UNIT PRODUCTION PER TRADE DEAL --
-- ================================== --

local LUXURIES = {}; -- Just here to get a list of resources categorized as luxury
for row in DB.Query("SELECT ID FROM Resources WHERE ResourceClassType = 'RESOURCECLASS_LUXURY'") do LUXURIES[row.ID] = true end

local STRATEGICS = {}; -- Just here to get a list of resources categorized as luxury
for row in DB.Query("SELECT ID FROM Resources WHERE ResourceClassType = 'RESOURCECLASS_RUSH' OR ResourceClassType = 'RESOURCECLASS_MODERN'") do STRATEGICS[row.ID] = true end

local unitClassKnightID		= GameInfoTypes["UNITCLASS_KNIGHT"]
local unitPromotionNdongoInfoID = GameInfoTypes["PROMOTION_NC_NDONGO_POMBO"]
local productionYield = GameInfoTypes["YIELD_PRODUCTION"]

function Nope_Ndongo_UA2_PlayerDoTurn(playerID) -- Begins the function, grabs the player's ID
	local pPlayer = Players[playerID] -- Defines a local variable equal to the ID of the current player. human specifically?
	local bHuman = pPlayer:IsHuman() -- Might not be using this
	
	local ndValue = 0 -- Contains the total value of Ndongo's trade deals for the purposes of the Production bonus
	if pPlayer:GetCivilizationType() ~= civilizationID then return end
	
	-- Adding 1 point for each Gold per turn received from other civs
	ndValue = ndValue + pPlayer:GetGoldPerTurnFromDiplomacy()
	if ndValue < 0 then
		ndValue = 0
	end
	print("Ndongo diplo gold: ", pPlayer:GetGoldPerTurnFromDiplomacy())
	
	for k, v in pairs(LUXURIES) do
		if pPlayer:GetResourceImport(k) > 0 then
			ndValue = ndValue + (pPlayer:GetResourceImport(k) * 7)
			print("Ndongo luxury trade")
		end
	end
	
	for k, v in pairs(STRATEGICS) do
		if pPlayer:GetResourceImport(k) > 0 then
			ndValue = ndValue + pPlayer:GetResourceImport(k)
			print("Ndongo strategic trade")
		end
	end
	
	-- Adding research agreements to the deal value variable
	for ID = 0, defineMaxMajorCivs -1, 1 do -- This all is just an iterator, right? This loop goes from 0 to the number of major civs minus 1 so it goes over every civ's ID
		local otherPlayer = Players[ID] -- For each iteration of the loop, defines a variable containing the player whose ID the loop is on
		local team = Teams[pPlayer:GetTeam()] -- Defines a variable containing the team of Ndongo's player
		local otherTeam = Teams[otherPlayer:GetTeam()] -- Defines a variable containing the team of otherPlayer
		if otherTeam:IsHasResearchAgreement(team) then -- Checks whether the other player's team has a trade agreement with Ndongo's team
			numAgreements = numAgreements + 1 -- Increments the number of active agreements by one
			ndValue = ndValue + 6 -- Adds 6 to Ndongo's total trade value if there's an active research agreement
			print("Ndongo research agreement")
		end
	end
	print("ndvalue: " .. ndValue)
	-- Calcaulates the necessary Production bonus by percentage
	if ndValue > 0 then -- Checks whether the value of all deals is above 0
		local finalValue = 0 -- This all just whips up a fancy value for the percent bonus you should get based on the value of your deals
		if ndValue > 310 then
			finalValue = (25 + ((ndValue - 310) * 0.015625))
		elseif ndValue > 150 then
			finalValue = (20 + ((ndValue - 150) * 0.03125))
		elseif ndValue > 70 then
			finalValue = (15 + ((ndValue - 70) * 0.0625))
		elseif ndValue > 30 then
			finalValue = (10 + ((ndValue - 30) * 0.125))
		elseif ndValue > 10 then
			finalValue = (5 + ((ndValue - 10) * 0.25))
		elseif ndValue > 0 then -- Could just be an else but whatever
			finalValue = (ndValue * 0.5)
		end
		for city in pPlayer:Cities() do
			--local numProd = (((city:GetDomainProductionModifier(domainLandID) + city:GetUnitProductionModifier(unitID))*finalValue)/100) -- Defines a variable that stores a value equal to the city's production modifier for land units? plus 20x the production modifier? of the specific unit, divided by 100... what is the production modifier? 
			--print("domain: " .. city:GetDomainProductionModifier(domainLandID) .. "unit: " .. city:GetUnitProductionModifier(unitID))
			local numProd = city:GetYieldRate(productionYield) * (finalValue/100)
			--print("finalvalue: ".. finalValue .. " prod:" .. numProd .. " turns left: " .. city:GetProductionTurnsLeft())
			--print("get production unit:" .. city:GetProductionUnit())
			--print("get unit production:" .. city:GetUnitProduction())
			--print("get production:" .. city:GetProduction())
			--print("get yield:" .. city:GetYieldRate(productionYield))
			if numProd > 0 and city:GetProductionTurnsLeft() > 0 and city:GetProductionUnit() > 0 then -- Checks whether the city is producing a land unit or has any production at all, and whether the city won't complete its production on this turn
				city:ChangeProduction(numProd) -- If so, adds the amount of Production calculated by numProd to the city's current production
				--print("Ndongo UA Section 2 has fired!")
			end
		end
	end
	
end

if JFD_IsCivilisationActive(civilizationID) then
	GameEvents.PlayerDoTurn.Add(Nope_Ndongo_UA2_PlayerDoTurn) -- Adds the above function to the PlayerDoTurn event
end

-- ====================================================================================== --
-- UA: CULTURE PER CITY-STATE YOU'RE THE SOLE FRIEND OF OR ARE FIGHTING ANOTHER FRIEND OF --
-- ====================================================================================== --

function Nope_Ndongo_UA1_PlayerDoTurn(playerID) -- Begins the function, grabs the player's ID
	--print("start of the city state loops")
	local pPlayer = Players[playerID] -- Defines a local variable equal to the ID of the current player. human specifically?
	local bHuman = pPlayer:IsHuman() -- Might not be using this
	
	local ndTotalCulture = 0 -- Tracks the total Culture to give to Ndongo
	if pPlayer:GetCivilizationType() == civilizationID then
		for otherPlayerID = defineMaxMajorCivs, defineMaxMajorCivs + defineMaxMinorCivs - 1 do -- Loops over all the city-states
			local pOtherPlayer = Players[otherPlayerID] -- Defines the city-state in a variable
			if (pOtherPlayer and pOtherPlayer:IsAlive() and pOtherPlayer:IsMinorCiv() and pOtherPlayer:IsEverAlive()) then -- Takes care of weird edge cases - I closed an empty parentheses here but I'm not sure if this is the right spot
				if pOtherPlayer:IsAllies(playerID) and pOtherPlayer:IsFriends(playerID) then -- Makes sure Ndongo is friends AND allies with the city-state
					local ndIsValidFriend = true -- Variable to check whether the city-state should provide Culture
					for otherMajorID = 0, defineMaxMajorCivs - 1 do -- Loops over every major civ - hooray second-order loop!
						if otherMajorID ~= playerID then -- Makes sure we're not screwing ourselves out of Culture
							local pOtherMajor = Players[otherMajorID]
							
							if pOtherMajor and pOtherMajor:IsEverAlive() and pOtherMajor:IsAlive() and (not (pOtherMajor:IsMinorCiv() or pOtherMajor:IsBarbarian())) then -- More weird edge cases
								if pOtherPlayer:IsFriends(otherMajorID) then -- Checks whether the city-state is friends with this civ
									--print("city state got a friend")
									ndIsValidFriend = false -- If they're friends, then Ndongo doesn't get Culture from this civ, UNLESS...
								end
							end
						end
					end
	
					if ndIsValidFriend then -- Adds 10 to Ndongo's total Culture counter if the "is valid friend" checker is still true after the loop ends
						ndTotalCulture = ndTotalCulture + 10
						--print("Ndongo is getting Culture from a city-state!")
					-- Might want a pop-up notification for the player here to let them know they're getting dunked if they failed the check
					end
				end
			end
		end
		-- Players[pPlayer]:ChangeJONSCulture(ndTotalCulture) -- Once every city-state is checked, give the player all the Culture they've earned
		pPlayer:ChangeJONSCulture(ndTotalCulture) -- Once every city-state is checked, give the player all the Culture they've earned
		--print("Ndongo's UA1 has fired successfully! total culture:" .. ndTotalCulture)
	end
end

if JFD_IsCivilisationActive(civilizationID) then
	GameEvents.PlayerDoTurn.Add(Nope_Ndongo_UA1_PlayerDoTurn) -- Adds the above function to the PlayerDoTurn event
end


-- ======================================================== --
-- UU: REDUCE INFLUENCE OF OTHER CIVS WHILE IN A CITY-STATE --
-- ======================================================== --

function Nope_Ndongo_UU_PlayerDoTurn(playerID) -- Begins the function, grabs the player's ID
	local pPlayer = Players[playerID] -- Defines a local variable equal to the ID of the current player. human specifically?
	local bHuman = pPlayer:IsHuman() -- Might not be using this
	--print("UU start")
	if pPlayer:GetUnitClassCount(unitClassKnightID) <= 0 then return end -- If the player has no Pombos, don't bother with this
	
	for unit in pPlayer:Units() do -- Loop over player's units
		if unit:IsHasPromotion(unitPromotionNdongoInfoID) then -- Checks whether a given unit is a Pombo
			--print("has unit")
			if JFD_IsInCityStateBorders(unit) then -- Checks whether the given Pombo is within the borders of a city-state
				local minorPlayerID = unit:GetPlot():GetOwner() -- Gets the ID of the city-state the Pombo is in
				local minorPlayer = Players[minorPlayerID] -- Gets the city-state itself and puts it in a variable
				
				if minorPlayer and minorPlayer:IsAlive() and minorPlayer:IsMinorCiv() and minorPlayer:IsEverAlive() then -- Edge case handling, making sure the city-state is alive and existent (note that you don't need to be friends with a city-state to drain influence)
					for otherMajorID = 0, defineMaxMajorCivs - 1 do -- Loop over every other major civ
						if otherMajorID ~= playerID then -- Make sure you're not nuking your own influence
							local pOtherMajor = Players[otherMajorID]
							if pOtherMajor and pOtherMajor:IsEverAlive() and pOtherMajor:IsAlive() and (not (pOtherMajor:IsMinorCiv() or pOtherMajor:IsBarbarian())) then -- TODO: Add a check to make sure the civs get along to begin with
								if minorPlayer:GetMinorCivFriendshipWithMajor(otherMajorID) > 0 then -- Checks whether the major civ's friendship with the city-state is above 0
									minorPlayer:ChangeMinorCivFriendshipWithMajor(otherMajorID, iInfluenceChangeAmount) -- Drops the influence that this major civ has with this city-state by 2
									--print("Ndongo's UU Lua has fired successfully!")
									if activePlayerID == otherMajorID then -- Might need an isHuman check here, for a pop-up
										local sMessage = Locale.ConvertTextKey(sInfluenceChangeMessage, minorPlayer:GetCivilizationShortDescription(), pPlayer:GetCivilizationShortDescription(), iInfluenceChangeAmount)
										Events.GameplayAlertMessage(sMessage)
									end
								end
							end
						end
					end
				end
			end
		end
	end
end

GameEvents.PlayerDoTurn.Add(Nope_Ndongo_UU_PlayerDoTurn) -- Adds the above function to the PlayerDoTurn event



-- ================= --
-- TRACK STARTING XP --
-- ================= --

-- TopHat wrote this. Thanks, TopHat!
local iDummyPromo = GameInfoTypes["PROMOTION_NC_NDONGO_KILOMBO_MARKER"]

function KilomboCheckNewUnit(playerID, unitID, hexVec, unitType)
	local pPlayer = Players[playerID]
	if not pPlayer then return end
	local pUnit = pPlayer:GetUnitByID(unitID)
	if pPlayer:GetCivilizationType() == civilizationID then
		if pUnit and (not pUnit:IsDead()) and (not pUnit:IsHasPromotion(iDummyPromo)) then
			pUnit:SetHasPromotion(iDummyPromo)
			--print("set dummy xp promotion")
			local iXP = pUnit:GetExperience()
			KilomboStartingUnitXP[playerID][unitID] = iXP
		end
	end
end
Events.SerialEventUnitCreated.Add(KilomboCheckNewUnit)

-- ======= --
-- KILOMBO --
-- ======= --

local iKilombo = GameInfoTypes["BUILDING_NC_NDONGO_KILOMBO"]
local iMultiplier = 5

function KilomboPrekill(playerID, unitID, unitType, iX, iY, bDelay, killerID)
	if bDelay then return end
	local pPlayer = Players[playerID]
	local pPlot = Map.GetPlot(iX, iY)
	local pUnit = pPlayer:GetUnitByID(unitID)
	if pUnit then
		if pPlayer:GetCivilizationType() == civilizationID then
			if pPlot and pPlot:GetOwner() == playerID then
				local pCity = pPlot:GetWorkingCity()
				if pCity and pCity:IsHasBuilding(iKilombo) then
					local iAllXP = pUnit:GetExperience()
					local iStartingXP = KilomboStartingUnitXP[playerID][unitID]
					local iCombatXP = iAllXP - iStartingXP
					pCity:ChangeProduction(iCombatXP * iMultiplier)
					--print("Ndongo UB Lua has fired! xp:" .. iCombatXP)
				end
			end
		end
	end
	
	KilomboStartingUnitXP[playerID][unitID] = nil
end
GameEvents.UnitPrekill.Add(KilomboPrekill)

print("NC_Ndongo_Functions.lua loaded successfully!")
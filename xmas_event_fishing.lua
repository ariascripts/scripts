local API = require("api")

API.SetDrawTrackedSkills(true)

local function getSpotToInteractWith()
    local fishLevel = API.XPLevelTable(API.GetSkillXP("FISHING"))
    if fishLevel >= 76 then
        return 313
    elseif fishLevel >= 50 then
        return 312
    elseif fishLevel >= 20 then
        return 30755
    end
    return 314
end

local BARREL_OF_FISH = 128783

API.Write_LoopyLoop(true)
while API.Read_LoopyLoop() do
    if Inventory:IsFull() then
        print("Depositing fish")
        if API.DoAction_Object1(0x29, API.OFF_ACT_GeneralObject_route0, { BARREL_OF_FISH }, 30) then
            local start = os.time()
            while Inventory:IsFull() and start + 10 > os.time() do
                API.RandomSleep2(300, 50, 50)
            end
        end
    else
        if API.ReadPlayerAnim() <= 0 then --24928 when fishing
            print("Interacting with spot")
            API.DoAction_NPC(0x29,API.OFF_ACT_InteractNPC_route,{ getSpotToInteractWith() },50)
            API.RandomSleep2(3000, 50, 3000)
            API.WaitUntilMovingEnds(10,4)
        end
    end
    API.RandomSleep2(100, 100, 100)
end
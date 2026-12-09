local API = require("api")

API.SetDrawTrackedSkills(true)

local function getSpotToInteractWith()
    local level = API.XPLevelTable(API.GetSkillXP("WOODCUTTING"))
    if level >= 30 then
        return 131809
    end
    return 131808
end

local LOG_SPLITTING_STUMP = 131812
local LOG_STOCKPILE = 131813

API.Write_LoopyLoop(true)
while API.Read_LoopyLoop() do
    if Inventory:IsFull() then
        if Inventory:GetItemAmount("Fir logs") > 0 or Inventory:GetItemAmount("Hearty fir logs") > 0 then
            print("Splitting logs")
            if not API.CheckAnim(100) then
                if API.DoAction_Object1(0x3b, API.OFF_ACT_GeneralObject_route0, { LOG_SPLITTING_STUMP }, 30) then
                    API.RandomSleep2(3000, 50, 3000)
                    API.WaitUntilMovingEnds(10,4)
                end
            end
        else
            print("Depositing split logs")
            if API.DoAction_Object1(0x3b, API.OFF_ACT_GeneralObject_route0, { LOG_STOCKPILE }, 30) then
                local start = os.time()
                while Inventory:IsFull() and start + 5 > os.time() do
                    API.RandomSleep2(300, 50, 50)
                end
            end
        end
    else
        if API.ReadPlayerAnim() <= 0 then
            print("Interacting with tree")
            API.DoAction_Object1(0x3b,API.OFF_ACT_GeneralObject_route0,{ getSpotToInteractWith() },50)
            API.RandomSleep2(3000, 50, 3000)
            API.WaitUntilMovingEnds(10,4)
        end
    end
    API.RandomSleep2(100, 100, 100)
end

local API = require("api")

API.SetDrawTrackedSkills(true)

local PILE_OF_SNOW = 128785
local SNOWMAN = 318

local SNOW_PILE_POS = WPOINT.new(5202, 9776, 0)
local SNOWMAN_POS = WPOINT.new(5210, 9795, 0)

--20+ Fletching required
local function getRoute()
    local level = API.XPLevelTable(API.GetSkillXP("FLETCHING"))
    if level >= 50 and Inventory:GetItemAmount("Roughly round snowboulder") >= 8 then
        return API.OFF_ACT_GeneralObject_route3
    --snow boulders don't stack, so don't create them until I can make globes
    elseif level >= 50 and Inventory:InvStackSize("Snowball") >= 4 then
        return API.OFF_ACT_GeneralObject_route2
    end
    return API.OFF_ACT_GeneralObject_route1
end

API.Write_LoopyLoop(true)
while API.Read_LoopyLoop() do
    if not API.CheckAnim(100) then
        if Inventory:GetItemAmount("Perfectly globe-sized snowball") >= 1 then
            API.DoAction_NPC(0x29,API.OFF_ACT_InteractNPC_route,{ SNOWMAN },50) --place snowball on snowman
            API.WaitUntilMovingEnds(10,4)
            API.DoAction_NPC(0x29,API.OFF_ACT_InteractNPC_route2,{ SNOWMAN },50) --remove snowball from snowman
        else
            API.DoAction_Object1(0x29, getRoute(), { PILE_OF_SNOW }, 30)
            API.RandomSleep2(3000, 50, 3000)
            API.WaitUntilMovingEnds(10,4)
        end
    end
    API.RandomSleep2(100, 100, 100)
end

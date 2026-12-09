local API = require("api")

API.SetDrawTrackedSkills(true)

--20+ Fletching required
local function getRoute()
    local level = API.XPLevelTable(API.GetSkillXP("FLETCHING"))
    if level >= 50 then
        return API.OFF_ACT_GeneralObject_route3
    elseif level >= 30 then
        return API.OFF_ACT_GeneralObject_route2
    end
    return API.OFF_ACT_GeneralObject_route1
end

local PILE_OF_SNOW = 128785

API.Write_LoopyLoop(true)
while API.Read_LoopyLoop() do
    if not API.CheckAnim(100) then
        API.DoAction_Object1(0x29, getRoute(), { PILE_OF_SNOW }, 30)
    end

    API.RandomSleep2(100, 100, 100)
end
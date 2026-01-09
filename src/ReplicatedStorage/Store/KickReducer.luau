--[[
    KickReducer - Pure reducer for kick state

    Handles state transitions for kick power.
    State shape: { Power = number }
]]

export type KickState = {
    Power: number,
}

local INITIAL_STATE: KickState = {
    Power = 50,
}

local MIN_POWER = 0
local MAX_POWER = 100

local function KickReducer(state: KickState?, action: { type: string, [string]: any }): KickState
    local currentState = state or INITIAL_STATE

    if action.type == "AdjustPower" then
        local newPower = math.clamp(currentState.Power + action.amount, MIN_POWER, MAX_POWER)
        return {
            Power = newPower,
        }
    end

    return currentState
end

return KickReducer

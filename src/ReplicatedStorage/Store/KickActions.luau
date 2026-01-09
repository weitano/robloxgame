--[[
    KickActions - Action creators for kick state management

    Pure functions that create action objects for the KickReducer.
]]

export type AdjustPowerAction = {
    type: "AdjustPower",
    amount: number,
}

export type KickAction = AdjustPowerAction

local KickActions = {}

function KickActions.AdjustPower(amount: number): AdjustPowerAction
    return {
        type = "AdjustPower",
        amount = amount,
    }
end

return KickActions

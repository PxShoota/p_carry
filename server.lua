RegisterNetEvent("carry:startCarry")
AddEventHandler("carry:startCarry", function(target)
    local src = source
    TriggerClientEvent("carry:doCarry", src, target)
    TriggerClientEvent("carry:beingCarried", target, src)
end)

RegisterNetEvent("carry:stopCarry")
AddEventHandler("carry:stopCarry", function(target)
    local src = source
    TriggerClientEvent("carry:stop", src)
    TriggerClientEvent("carry:stop", target)
end)

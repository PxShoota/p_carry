local carrying = false
local carriedPlayer = nil

RegisterCommand("carry", function()
    if carrying then
        TriggerServerEvent("carry:stopCarry", carriedPlayer)
        carrying = false
        carriedPlayer = nil
        ClearPedSecondaryTask(PlayerPedId())
        return
    end

    local closestPlayer, closestDistance = GetClosestPlayer()

    if closestPlayer ~= -1 and closestDistance < 3.0 then
        TriggerServerEvent("carry:startCarry", GetPlayerServerId(closestPlayer))
    else
        print("❌ No player close enough to carry.")
    end
end)

--- animation for the carrying person
RegisterNetEvent("carry:doCarry")
AddEventHandler("carry:doCarry", function(target)
    local ped = PlayerPedId()

    carrying = true
    carriedPlayer = target

    RequestAnimDict("missfinale_c2mcs_1")
    while not HasAnimDictLoaded("missfinale_c2mcs_1") do Wait(10) end

    -- Animation of holding the person on your shoulder
    TaskPlayAnim(ped, "missfinale_c2mcs_1", "fin_c2_mcs_1_camman", 8.0, -8.0, -1, 49, 0, false, false, false)
end)

--- animation for being carried
RegisterNetEvent("carry:beingCarried")
AddEventHandler("carry:beingCarried", function(source)
    local ped = PlayerPedId()

    RequestAnimDict("nm")
    while not HasAnimDictLoaded("nm") do Wait(10) end

    TaskPlayAnim(ped, "nm", "firemans_carry", 8.0, -8.0, -1, 33, 0, false, false, false)

    AttachEntityToEntity(
        ped,
        GetPlayerPed(GetPlayerFromServerId(source)),
        0,                 -- bone ID
        0.27, 0.15, 0.45,  -- x,y,z offsets for OVER THE SHOULDER
        0.0, 0.0, 90.0,    -- rotation (90° rotates properly over shoulder)
        false, false, false, false, 2, true
    )
end)

RegisterNetEvent("carry:stop")
AddEventHandler("carry:stop", function()
    local ped = PlayerPedId()
    ClearPedTasks(ped)
    DetachEntity(ped, true, true)
end)

function GetClosestPlayer()
    local players = GetActivePlayers()
    local closestDistance = -1
    local closestPlayer = -1
    local plyPed = PlayerPedId()
    local plyCoords = GetEntityCoords(plyPed)

    for _,player in ipairs(players) do
        if player ~= PlayerId() then
            local targetPed = GetPlayerPed(player)
            local dist = #(plyCoords - GetEntityCoords(targetPed))

            if closestDistance == -1 or dist < closestDistance then
                closestPlayer = player
                closestDistance = dist
            end
        end
    end
    return closestPlayer, closestDistance
end

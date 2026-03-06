local extraNumber = 8

RegisterCommand("toggleextra8", function()
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)

    if vehicle == 0 then return end
    if GetPedInVehicleSeat(vehicle, -1) ~= ped then return end

    if DoesExtraExist(vehicle, extraNumber) then
        if IsVehicleExtraTurnedOn(vehicle, extraNumber) then
            SetVehicleExtra(vehicle, extraNumber, 1)
            SendNUIMessage({ action = "show", type = "off" })
        else
            SetVehicleExtra(vehicle, extraNumber, 0)
            SendNUIMessage({ action = "show", type = "on" })
        end
    end
end, false)

RegisterKeyMapping("toggleextra8", "Hakuvalot", "keyboard", "F7")
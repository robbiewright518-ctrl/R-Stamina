-- Infinite Stamina Script (Client-side)
-- Author: Robbie
-- Description: Keeps player stamina full at all times

CreateThread(function()
    while true do
        Wait(2000) -- Check every second to reduce CPU usage
        local playerPed = PlayerPedId()
        if DoesEntityExist(playerPed) then
            RestorePlayerStamina(PlayerId(), 1.0) -- Fully restore stamina
        end
    end
end)
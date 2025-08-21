local nitros = {}

-- QBox Optimized Usable Item Registration
if GetResourceState("es_extended") == "started" then
  Framework.RegisterUsableItem(Config.NitroItem, function(src)
    TriggerClientEvent('ak4y-hud:setupNitro', src)
  end)

  Framework.RegisterServerCallback("ak4y-hud:getVehicleNitro", function(src, cb, plate)
    cb(nitros[plate])
  end)
else
  Framework.Functions.CreateUseableItem(Config.NitroItem, function(src)
    TriggerClientEvent('ak4y-hud:setupNitro', src)
  end)

  Framework.Functions.CreateCallback("ak4y-hud:getVehicleNitro", function(src, cb, plate)
    cb(nitros[plate])
  end)
end

-- QBox Optimized Nitro Management
RegisterServerEvent('ak4y-hud:setVehicleNitro', function(plate, count)
  if plate and count then
    nitros[plate] = count
  end
end)

RegisterServerEvent('ak4y-hud:removeNitroItem', function()
  local src = source

  if GetResourceState("es_extended") == "started" then
    Player = Framework.GetPlayerFromId(src)
    if Player then
      Player.removeInventoryItem(Config.NitroItem, 1)
    end
  else
    -- QBox optimized item removal
    local success = RemoveQBoxItem(src, Config.NitroItem, 1)
    if success then
      TriggerClientEvent('QBCore:Notify', src, 'Nitro installed successfully!', 'success')
    else
      TriggerClientEvent('QBCore:Notify', src, 'Failed to install nitro!', 'error')
    end
  end
end)

-- QBox Specific Nitro Functions
function GetVehicleNitro(plate)
  return nitros[plate] or 0
end

function SetVehicleNitro(plate, amount)
  if plate and amount then
    nitros[plate] = amount
    return true
  end
  return false
end

-- Export functions for other resources
exports('GetVehicleNitro', GetVehicleNitro)
exports('SetVehicleNitro', SetVehicleNitro)
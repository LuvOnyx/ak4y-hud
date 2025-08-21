local nitros = {}

if GetResourceState("es_extended") == "started" then
  Framework.RegisterUsableItem(Config.NitroItem, function(src)
    TriggerClientEvent('realwrld-hud:setupNitro', src)
  end)

  Framework.RegisterServerCallback("realwrld-hud:getVehicleNitro", function(src, cb, plate)
    cb(nitros[plate])
  end)
else
  Framework.Functions.CreateUseableItem(Config.NitroItem, function(src)
    TriggerClientEvent('realwrld-hud:setupNitro', src)
  end)

  Framework.Functions.CreateCallback("realwrld-hud:getVehicleNitro", function(src, cb, plate)
    cb(nitros[plate])
  end)
end

RegisterServerEvent('realwrld-hud:setVehicleNitro', function(plate, count)
  nitros[plate] = count
end)

RegisterServerEvent('realwrld-hud:removeNitroItem', function()
  local src = source

  if GetResourceState("es_extended") == "started" then
    Player = Framework.GetPlayerFromId(src)
    Player.removeInventoryItem(Config.NitroItem, 1)
  else
    Player = Framework.Functions.GetPlayer(src)
    Player.Functions.RemoveItem(Config.NitroItem, 1)
  end
end)
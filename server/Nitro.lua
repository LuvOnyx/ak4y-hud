local nitros = {}

-- QBox Useable Item
exports.qbx_core:CreateUseableItem(Config.NitroItem, function(source, item)
    TriggerClientEvent('ak4y-hud:setupNitro', source)
end)

-- QBox Callback
lib.callback.register("ak4y-hud:getVehicleNitro", function(source, plate)
    return nitros[plate]
end)

RegisterServerEvent('ak4y-hud:setVehicleNitro', function(plate, count)
  nitros[plate] = count
end)

RegisterServerEvent('ak4y-hud:removeNitroItem', function()
    local src = source
    local player = exports.qbx_core:GetPlayer(src)
    if player then
        player.Functions.RemoveItem(Config.NitroItem, 1)
    end
end)
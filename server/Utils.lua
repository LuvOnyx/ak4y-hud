-- Framework Detection and Setup
Framework = nil 

if GetResourceState("es_extended") == "started" then
    Framework = exports['es_extended']:getSharedObject()
elseif GetResourceState("qb-core") == "started" then
    Framework = exports["qb-core"]:GetCoreObject()
end

-- QBox Optimized Server Callback Registration
function registerServerCallback(...)
    if GetResourceState("es_extended") == "started" then
        Framework.RegisterServerCallback(...)
    else
        Framework.Functions.CreateCallback(...)
    end
end

-- QBox Specific Helper Functions
function GetQBoxPlayer(source)
    if GetResourceState("qb-core") == "started" then
        return Framework.Functions.GetPlayer(source)
    end
    return nil
end

function GetQBoxPlayerData(source)
    local Player = GetQBoxPlayer(source)
    if Player then
        return Player.PlayerData
    end
    return nil
end

-- QBox Money Management Functions
function AddQBoxMoney(source, moneyType, amount)
    local Player = GetQBoxPlayer(source)
    if Player then
        Player.Functions.AddMoney(moneyType, amount)
        return true
    end
    return false
end

function RemoveQBoxMoney(source, moneyType, amount)
    local Player = GetQBoxPlayer(source)
    if Player then
        Player.Functions.RemoveMoney(moneyType, amount)
        return true
    end
    return false
end

-- QBox Item Management Functions
function AddQBoxItem(source, item, amount, info)
    local Player = GetQBoxPlayer(source)
    if Player then
        Player.Functions.AddItem(item, amount, false, info)
        return true
    end
    return false
end

function RemoveQBoxItem(source, item, amount)
    local Player = GetQBoxPlayer(source)
    if Player then
        Player.Functions.RemoveItem(item, amount)
        return true
    end
    return false
end
-- QBox Framework Integration
Config.FetchUserInfo = function()
  local PlayerData = exports.qbx_core:GetPlayerData()
  local money = PlayerData.money.cash or 0
  local bank = PlayerData.money.bank or 0
  local plyJobLabel = PlayerData.job.label

  local plyWeapon = exports.ox_inventory:getCurrentWeapon()
  if plyWeapon == nil then
    plyWeapon = {
      name = "",
      label = "",
      metadata = {
        ammo = 0
      }
    }
  end

  local hour = GetClockHours()
  local minute = GetClockMinutes()
  if hour < 10 then
    hour = "0" .. hour
  end
  if minute < 10 then
    minute = "0" .. minute
  end
  local ped = PlayerPedId()
  SendReactMessage("updateInfo", {
    onlineCount = #GetActivePlayers(),
    id = GetPlayerServerId(PlayerId()),
    cash = money,
    bank = bank,
    job = plyJobLabel,
    weapon = plyWeapon.name,
    weaponLabel = plyWeapon.label,
    ammoCount = plyWeapon.metadata.ammo,
    ammoMax = plyWeapon.name ~= "" and GetMaxAmmoInClip(ped, GetHashKey(plyWeapon.name)) or 0,
    time = hour .. ":" .. minute,
  })
end

local firstLoad = false

function triggerServerCallback(name, cb, ...)
  local result = lib.callback.await(name, false, ...)
  if cb then cb(result) end
end

function getPlayerData()
  return exports.qbx_core:GetPlayerData()
end

function ragdollP()
  if not SeatBelt then
    playerPed = PlayerPedId()
    local position = GetEntityCoords(playerPed)
    SetEntityCoords(playerPed, position.x, position.y, position.z - 0.47, true, true, true)
    SetEntityVelocity(playerPed, prevVelocity.x, prevVelocity.y, prevVelocity.z)
    Wait(1)
    SetPedToRagdoll(playerPed, 1000, 1000, 0, 0, 0, 0)
  end
end

function IsWhitelistedWeaponStress(weapon)
  if weapon then
    for _, v in pairs(Config.WhitelistedWeaponStress) do
      if weapon == v then
        return true
      end
    end
  end
  return false
end

function table_size(tbl)
  local count = 0
  for _ in pairs(tbl) do count = count + 1 end
  return count
end

Config = {}

-- QBox Specific Settings
Config.Framework = "qb-core" -- Framework being used
Config.Inventory = "ox_inventory" -- Inventory system being used

-- Vehicle Settings
Config.SpeedType = "KMH" -- KMH or MPH
Config.NitroKey = "X"
Config.SeatBeltKey = "B"
Config.SpeedMultiplier = 2.236936
Config.NitroItem = "nitrous"

-- Fuel System
Config.UseCustomFuel = false -- If you want to use custom fuel script, set this to true and set the export name below
Config.CustomFuel = function(vehicle)
    return exports['LegacyFuel']:GetFuel(vehicle)
end

-- UI Settings
Config.ServerLogo = 'https://files.catbox.moe/406f5v.png'
Config.InventoryImagePath = 'nui://ox_inventory/web/images/' 

-- Notification System (QBox Compatible)
---@class NotifyType: string | "info" | "success" | "error" | "warning"
---@param title string The title of the notification
---@param message string The message of the notification
---@param type NotifyType The type of the notification
---@param length number The length of the notification
---@param icon string The icon of the notification
Config.Notify = function(title, message, type, length, icon)
  if GetResourceState("ox_lib") == "started" then
    TriggerEvent("ox_lib:notify", {
      title = title,
      description = message,
      type = type,
      duration = length,
      icon = icon
    })
  else
    -- Fallback to QBox notifications
    TriggerEvent('QBCore:Notify', message, type, length)
  end
end

-- Stress System
Config.StressNotify = true
Config.MinStressToBlur = 50
Config.WhitelistedWeaponStress = { -- Weapons that won't stress
    `weapon_petrolcan`,
    `weapon_hazardcan`,
    `weapon_fireextinguisher`,
    `weapon_candycane`,
    `weapon_flashlight`,
    `weapon_ball`,
    `weapon_acidpackage`,
    `weapon_snowball`,
    `weapon_fertilizercan`,
    `gadget_parachute`,
    `weapon_flare`,
}

Config.AddStress = {
    ["on_shoot"] = {
        min = 1,
        max = 2,
        enable = true,
        chance = 20, -- Change to get stressed
    },
    ["on_fastdrive"] = {
        min = 1,
        max = 3,
        enable = true,
        minSpeed = 110, -- Minimum speed to get stressed
        chance = 50, -- Change to get stressed
    },
}

Config.RemoveStress = {
    ["on_eat"] = {
        min = 5,
        max = 10,
        enable = true,
    },
    ["on_drink"] = {
        min = 5,
        max = 10,
        enable = true,
    },
    ["on_swim"] = {
        min = 5,
        max = 10,
        enable = true,
    },
    ["on_run"] = {
        min = 5,
        max = 10,
        enable = true,
    }
}

-- QBox Specific Translations
Translations = {
  ["en"] = {
      ["NITRO"] = "Nitro",
      ["RUN_OUT_OF_NITRO"] = "Your nitro has run out!",
      ["NO_NITRO"] = "You don't have any nitro!",
      ["CANT_INSTALL_IN_CAR"] = "You can't install nitro while sitting in a car",
      ["FILLED_UP_NITRO"] = "You have filled up your nitro!",
      ["NO_CAR"] = "You are not near a vehicle!",
      ["STRESS"] = "Stress",
      ["YOUR_STRESS"] = "Your stress is %s",
      ["HUD_TOGGLE"] = "HUD Toggled",
      ["SETTINGS_SAVED"] = "Settings saved successfully!",
  }, 
}
-- Ak4y HUD - QBox FiveM Configuration Example
-- Copy this file to Config.lua and modify as needed

Config = {}

-- ========================================
-- QBox Specific Settings
-- ========================================
Config.Framework = "qb-core" -- Framework being used
Config.Inventory = "ox_inventory" -- Inventory system being used

-- ========================================
-- Vehicle Settings
-- ========================================
Config.SpeedType = "KMH" -- KMH or MPH
Config.NitroKey = "X" -- Key to activate nitro
Config.SeatBeltKey = "B" -- Key to toggle seatbelt
Config.SpeedMultiplier = 2.236936 -- Speed conversion multiplier
Config.NitroItem = "nitrous" -- Item name for nitro in your inventory

-- ========================================
-- Fuel System
-- ========================================
Config.UseCustomFuel = false -- Set to true if using custom fuel script
Config.CustomFuel = function(vehicle)
    -- Example for LegacyFuel
    return exports['LegacyFuel']:GetFuel(vehicle)
    -- Example for other fuel systems:
    -- return exports['your-fuel-script']:GetFuel(vehicle)
end

-- ========================================
-- UI Settings
-- ========================================
Config.ServerLogo = 'https://your-server-logo.png' -- Your server logo URL
Config.InventoryImagePath = 'nui://ox_inventory/web/images/' -- ox_inventory image path

-- ========================================
-- Notification System
-- ========================================
Config.Notify = function(title, message, type, length, icon)
  if GetResourceState("ox_lib") == "started" then
    -- Use ox_lib notifications if available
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

-- ========================================
-- Stress System
-- ========================================
Config.StressNotify = true -- Enable stress notifications
Config.MinStressToBlur = 50 -- Minimum stress level to apply blur effect

-- Weapons that won't cause stress
Config.WhitelistedWeaponStress = {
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

-- Activities that add stress
Config.AddStress = {
    ["on_shoot"] = {
        min = 1,
        max = 2,
        enable = true,
        chance = 20, -- Percentage chance to get stressed
    },
    ["on_fastdrive"] = {
        min = 1,
        max = 3,
        enable = true,
        minSpeed = 110, -- Minimum speed to get stressed (KMH)
        chance = 50, -- Percentage chance to get stressed
    },
}

-- Activities that remove stress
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

-- ========================================
-- Translations
-- ========================================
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
  -- Add more languages as needed
  ["es"] = {
      ["NITRO"] = "Nitro",
      ["RUN_OUT_OF_NITRO"] = "¡Tu nitro se ha agotado!",
      ["NO_NITRO"] = "¡No tienes nitro!",
      ["CANT_INSTALL_IN_CAR"] = "No puedes instalar nitro mientras estás en un coche",
      ["FILLED_UP_NITRO"] = "¡Has llenado tu nitro!",
      ["NO_CAR"] = "¡No estás cerca de un vehículo!",
      ["STRESS"] = "Estrés",
      ["YOUR_STRESS"] = "Tu estrés es %s",
      ["HUD_TOGGLE"] = "HUD Alternado",
      ["SETTINGS_SAVED"] = "¡Configuración guardada exitosamente!",
  }
}

-- ========================================
-- QBox Specific Configuration Tips
-- ========================================

-- 1. Make sure your nitrous item exists in ox_inventory/data/items.lua:
-- ['nitrous'] = {
--     label = 'Nitrous Oxide',
--     weight = 1000,
--     stack = true,
--     close = true,
--     description = "Nitrous oxide for vehicles"
-- },

-- 2. If using custom fuel, update the CustomFuel function above

-- 3. For custom notifications, modify the Config.Notify function

-- 4. To add more stress activities, add them to Config.AddStress or Config.RemoveStress

-- 5. To customize the UI, edit files in the web/src directory
# QBox FiveM Conversion Complete

## Overview
This AK4Y HUD resource has been successfully converted from ESX/QBCore compatibility to QBox FiveM framework.

## Major Changes Made

### 1. Framework Dependencies
- **fxmanifest.lua**: Added `qbx_core` dependency and `@ox_lib/init.lua` as shared script
- Removed ESX and QBCore framework detection code

### 2. Configuration Updates
- **Config.lua**: Updated notification system to use `exports.qbx_core:Notify()`
- Added `Config.Locale = "en"` for translation support
- Added missing nitro configuration variables (`NitroForce`, `RemoveNitroOnMilliseconds`)

### 3. Server-Side Changes
- **server/Utils.lua**: Replaced framework detection with QBox integration
- **server/Nitro.lua**: 
  - Updated useable item registration to use `exports.qbx_core:CreateUseableItem()`
  - Converted callbacks to use `lib.callback.register()`
  - Updated player item removal to use QBox player functions

### 4. Client-Side Changes
- **client/Utils/Functions.lua**: 
  - Simplified player data fetching to use `exports.qbx_core:GetPlayerData()`
  - Updated money/bank access to use QBox data structure
  - Fixed callback system to use `lib.callback.await()`
- **client/Status.lua**: Updated hunger/thirst data fetching for QBox metadata structure

### 5. Framework Functions Converted
| Old Function | New Function |
|--------------|-------------|
| `Framework.RegisterServerCallback()` | `lib.callback.register()` |
| `Framework.TriggerServerCallback()` | `lib.callback.await()` |
| `Framework.Functions.GetPlayerData()` | `exports.qbx_core:GetPlayerData()` |
| `Framework.Functions.CreateUseableItem()` | `exports.qbx_core:CreateUseableItem()` |
| `Framework.Functions.GetPlayer()` | `exports.qbx_core:GetPlayer()` |

## Dependencies Required
- `qbx_core` - Main QBox framework
- `ox_lib` - For callbacks and utilities
- `ox_inventory` - For weapon data (existing dependency)

## Features Maintained
- ✅ Vehicle speedometer and HUD
- ✅ Nitro system with visual effects
- ✅ Stress system
- ✅ Hunger/thirst display
- ✅ Money and job information
- ✅ Minimap customization
- ✅ Seatbelt system
- ✅ All UI components and animations

## Installation Notes
1. Ensure `qbx_core` is installed and running
2. Ensure `ox_lib` is installed and running
3. The resource should work immediately with QBox servers
4. No database changes required
5. All existing configuration options remain functional

## Testing Recommendations
- Test nitro item usage and installation
- Verify HUD displays correct player data (money, job, hunger, thirst)
- Test stress system functionality
- Verify notifications work properly
- Test vehicle speedometer and fuel display
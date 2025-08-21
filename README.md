# Ak4y HUD - QBox FiveM Edition

A modern, feature-rich HUD system optimized for QBox FiveM servers.

## Features

- **Vehicle HUD**: Speed, fuel, RPM, gear, nitro system
- **Player Status**: Health, armor, hunger, thirst, stress, stamina
- **Interactive UI**: Draggable, customizable interface
- **Nitro System**: Complete nitro installation and management
- **Stress System**: Dynamic stress management with activities
- **QBox Integration**: Full compatibility with QBox framework
- **ox_inventory Support**: Seamless integration with ox_inventory

## Dependencies

- `qb-core`
- `ox_inventory`
- `ox_lib` (optional, for enhanced notifications)

## Installation

1. **Download the resource**
   ```bash
   cd resources
   git clone [repository-url] ak4y-hud
   ```

2. **Install dependencies**
   ```bash
   cd ak4y-hud/web
   npm install
   npm run build
   ```

3. **Add to server.cfg**
   ```cfg
   ensure ak4y-hud
   ```

4. **Configure the resource**
   - Edit `Config.lua` to match your server settings
   - Ensure all dependencies are started before this resource

## Configuration

### Basic Settings
```lua
Config.Framework = "qb-core"
Config.Inventory = "ox_inventory"
Config.SpeedType = "KMH" -- or "MPH"
```

### Nitro System
```lua
Config.NitroItem = "nitrous" -- Item name in your inventory
Config.NitroKey = "X" -- Key to activate nitro
```

### Stress System
```lua
Config.StressNotify = true
Config.MinStressToBlur = 50
```

## Usage

### Commands
- `/hud` - Toggle HUD settings menu

### Controls
- `Ctrl + Left Click` - Open settings menu
- `X` - Activate nitro (when installed)
- `B` - Toggle seatbelt

### Nitro Installation
1. Obtain a nitrous item
2. Use the item while near a vehicle
3. Nitro will be installed and can be activated with the configured key

## QBox Specific Features

- **Money Integration**: Automatic cash/bank display
- **Job System**: Real-time job information
- **Metadata Support**: Hunger/thirst from QBox metadata
- **Notification System**: QBox native notifications
- **Item Management**: Seamless ox_inventory integration

## Customization

### UI Customization
The UI is built with React and can be customized in the `web/src` directory.

### Styling
- Edit `web/src/index.scss` for global styles
- Modify `web/src/theme/` for theme customization
- Update `web/tailwind.config.js` for Tailwind CSS customization

### Adding New Features
1. Add client-side logic in `client/` directory
2. Add server-side logic in `server/` directory
3. Update UI components in `web/src/Components/`
4. Add configuration options in `Config.lua`

## Troubleshooting

### Common Issues

1. **HUD not showing**
   - Ensure `qb-core` is started before this resource
   - Check console for errors

2. **Nitro not working**
   - Verify the nitrous item exists in your inventory
   - Check if ox_inventory is properly configured

3. **Money not displaying**
   - Ensure QBox player data is loading correctly
   - Check if the money structure matches your QBox version

### Debug Mode
Enable debug mode by uncommenting the debug UI in `fxmanifest.lua`:
```lua
ui_page {
  'web/debug/index.html',
}
```

## Support

- Discord: discord.gg/ak4y
- GitHub Issues: [Repository Issues]
- Documentation: [Wiki Link]

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Credits

- **Original Authors**: almez#0 & ak4y
- **QBox Conversion**: Optimized for QBox FiveM
- **UI Framework**: React with Chakra UI
- **Styling**: Tailwind CSS
fx_version 'cerulean'
game 'gta5'

author 'almez#0 & ak4y | Converted for QBox'
description 'Ak4y Hud - Optimized for QBox FiveM | discord.gg/ak4y'
version '2.0.0'

client_scripts {
  'client/**',
}

shared_scripts {
  'Config.lua',
}

server_scripts {
  'server/Utils.lua',
  'server/Nitro.lua',
}

ui_page {
  "web/build/index.html",
}

files {
  "web/build/index.html",
  "web/build/static/js/*.js",
  "web/build/static/css/*.css",
  "web/build/static/media/*.png",
  "web/build/static/media/*.svg",
  "web/build/static/media/*.ico",
}

lua54 'yes'

dependencies {
  'qb-core',
  'ox_inventory'
}
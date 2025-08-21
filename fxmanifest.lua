fx_version 'cerulean'

game 'gta5'
author 'Real Wrld'
description 'Real Wrld HUD'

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

-- ui_page {
--   'web/debug/index.html',
-- }

-- files {
--   "web/debug/index.html",
-- }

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
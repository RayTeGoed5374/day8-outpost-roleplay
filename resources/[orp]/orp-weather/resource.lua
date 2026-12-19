name 'orp-weather'
version '0.1.0'
author 'Steel Hull Studio'
description 'The weather line of the ORP HUD: condition, temperature, wind and shelter under the compass, with d8-weather events when it runs'
game_version '3.5'

config 'config.lua'
ui_page 'html/index.html'
files { 'html/index.html', 'html/orp.css', 'html/style.css', 'html/app.js', 'html/fonts/*' }
dependencies { 'orp-ui' }
client_scripts { 'client/*.lua' }

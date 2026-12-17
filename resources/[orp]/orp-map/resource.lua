name 'orp-map'
version '0.1.0'
author 'Steel Hull Studio'
description 'Custom interactive NUI map powered by Day8 A10 GetMapInfo() and GetWorldPOIs() with zoom, pan, POI search and live player heading'
game_version '3.5'

dependencies { 'orp-core' }
config 'config.lua'
ui_page 'ui/index.html'
server_scripts { 'server/*.lua' }
client_scripts { 'client/*.lua' }
files { 'ui/*' }

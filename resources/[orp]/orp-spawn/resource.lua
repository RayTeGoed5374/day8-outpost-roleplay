name 'orp-spawn'
version '0.1.7'
author 'Steel Hull Studio'
description 'qb-spawn style NUI spawn selector with Last Location and safe terrain-height teleports'
game_version '3.5'

dependencies { 'orp-core' }
config 'config.lua'
ui_page 'ui/index.html'
server_scripts { 'server/*.lua' }
client_scripts { 'client/*.lua' }
files { 'ui/*' }

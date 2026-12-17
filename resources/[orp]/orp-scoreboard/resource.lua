name 'orp-scoreboard'
version '0.1.0'
author 'Steel Hull Studio'
description 'qb-scoreboard style on-demand NUI scoreboard showing online count, on-duty Police/EMS/Mechanic and player list without broadcast floods'
game_version '3.5'

dependencies { 'orp-core' }
config 'config.lua'
ui_page 'ui/index.html'
server_scripts { 'server/*.lua' }
client_scripts { 'client/*.lua' }
files { 'ui/*' }

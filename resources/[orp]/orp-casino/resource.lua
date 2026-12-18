name 'orp-casino'
version '0.1.0'
author 'Steel Hull Studio'
description 'Casino: slot machines and roulette in an NUI table, every spin decided and paid on the server'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
ui_page 'ui/index.html'
server_scripts { 'server/*.lua' }
client_scripts { 'client/*.lua' }
files { 'ui/*', 'ui/fonts/*' }

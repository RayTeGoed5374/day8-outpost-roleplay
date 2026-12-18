name 'orp-casino'
version '0.1.0'
author 'Steel Hull Studio'
description 'Casino: slots, roulette, blackjack, dice and a wheel of fortune in an NUI table, every round decided and paid on the server'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
ui_page 'ui/index.html'
server_scripts { 'server/*.lua' }
client_scripts { 'client/*.lua' }
files { 'ui/*', 'ui/fonts/*' }

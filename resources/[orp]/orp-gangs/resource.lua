name 'orp-gangs'
version '0.1.0'
author 'Steel Hull Studio'
description 'Gangs: player-made crews with a shared account, and turfs they capture by holding them, which pay income every hour'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

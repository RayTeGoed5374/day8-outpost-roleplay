name 'orp-heist'
version '0.1.0'
author 'Steel Hull Studio'
description 'Bank heists: crack a vault with a lockpick, hold the room while the police come, take black money'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core', 'orp-dispatch' }
server_scripts { 'server/*.lua' }

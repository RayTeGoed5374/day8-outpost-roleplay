name 'orp-lottery'
version '0.1.0'
author 'Steel Hull Studio'
description 'Lottery: tickets at kiosks, a daily draw at a set hour, the pot rolls over when too few tickets are sold'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

name 'orp-taximeter'
version '0.1.0'
author 'Steel Hull Studio'
description 'Taxi meter: a driver on duty starts the meter with passengers aboard, the distance driven sets the fare, and orp-billing sends the invoice'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core', 'orp-billing' }
server_scripts { 'server/*.lua' }

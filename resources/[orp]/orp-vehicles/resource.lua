-- orp-vehicles: the dealer, gas stations and the vehicle registry (docs/VEHICLES.md)
name 'orp-vehicles'
version '0.1.0'
author 'Steel Hull Studio'
description 'Vehicles: buy and sell at the dealer, gas cans at gas stations, registration papers with plates; keys and garages once Day8 has vehicle natives'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

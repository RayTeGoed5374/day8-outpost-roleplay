name 'orp-fuel'
version '0.1.0'
author 'Steel Hull Studio'
description 'LegacyFuel-style petrol stations: map blips, pump interactions, live refuel pricing via orp-core and SetVehicleFuel'
game_version '3.5'

dependencies { 'orp-core' }
config 'config.lua'
server_scripts { 'server/*.lua' }

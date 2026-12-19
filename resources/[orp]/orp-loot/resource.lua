name 'orp-loot'
version '0.1.0'
author 'Steel Hull Studio'
description 'Every loot container, zombie loot bag and air drop filled from Lua: the game loot.xml as Lua tables with the same values, a fast roller, overrides, rules and safe zones in one config table'
game_version '3.5'

config 'config.lua'
server_scripts { 'data/*.lua', 'server/roller.lua', 'server/main.lua' }

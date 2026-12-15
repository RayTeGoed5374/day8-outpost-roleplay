-- orp-core: the heart of Outpost Roleplay (docs/CORE.md)
name 'orp-core'
version '0.3.1'
author 'Steel Hull Studio'
description 'Characters, money (cash, bank, black), jobs with grades, society accounts and paychecks'
game_version '3.5'

config 'config.lua'                 -- settings for server owners; defaults in config.default.lua
server_scripts { 'server/*.lua' }

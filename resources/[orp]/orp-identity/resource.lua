-- orp-identity: character registration (docs/IDENTITY.md). Commands for now; the HTML creator comes with NUI.
name 'orp-identity'
version '0.1.0'
author 'Steel Hull Studio'
description 'Character registration: first name, last name and date of birth, unique names per server'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

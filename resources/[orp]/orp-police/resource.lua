-- orp-police: duty, cuffs, search, fines, jail and 911 calls (docs/POLICE.md)
name 'orp-police'
version '0.1.0'
author 'Steel Hull Studio'
description 'Police: duty at the station, cuffs, search and confiscate, fines to the police account, jail with time served, 911 calls'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

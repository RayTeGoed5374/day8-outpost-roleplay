name 'orp-adverts'
version '0.1.0'
author 'Steel Hull Studio'
description 'Adverts: players and businesses pay for a line in the chat, with cooldowns, a word filter and staff bans'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

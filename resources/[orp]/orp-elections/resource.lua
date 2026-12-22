name 'orp-elections'
version '0.1.0'
author 'Steel Hull Studio'
description 'Elections for mayor: candidates register during the campaign, players vote at polling stations, the winner holds the office for a term'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

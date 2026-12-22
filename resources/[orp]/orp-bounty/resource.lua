name 'orp-bounty'
version '0.1.0'
author 'Steel Hull Studio'
description 'Bounty boards: zombie contracts with a kill count and a time limit, paid per kill and on completion, with a daily cap'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

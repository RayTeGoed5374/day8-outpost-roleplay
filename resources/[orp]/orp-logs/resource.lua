name 'orp-logs'
version '0.1.1'
author 'Steel Hull Studio'
description 'Sends ORP logs (money, jobs, admin actions, players) to Discord webhooks, batched'
game_version '3.5'

config 'config.lua'
server_scripts { 'server/*.lua' }

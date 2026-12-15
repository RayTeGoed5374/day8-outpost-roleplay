name 'orp-ems'
version '0.3.0'
author 'Steel Hull Studio'
description 'EMS: deaths alert medics on duty, a hospital bill on respawn, medical supplies from the EMS account, downed state with revives, bleed-out and respawn at the hospital'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core', 'orp-dispatch' }
content_scripts { 'content/*.lua' }
server_scripts { 'server/*.lua' }

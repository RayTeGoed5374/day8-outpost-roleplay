-- orp-ems: the hospital, death alerts, hospital bills, medical supplies and revives (docs/EMS.md)
name 'orp-ems'
version '0.2.0'
author 'Steel Hull Studio'
description 'EMS: deaths alert medics on duty, a hospital bill on respawn, medical supplies from the EMS account, revives once Day8 has a downed state'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core', 'orp-dispatch' }
server_scripts { 'server/*.lua' }

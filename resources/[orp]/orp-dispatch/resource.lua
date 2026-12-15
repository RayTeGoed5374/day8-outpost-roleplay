-- orp-dispatch: calls to jobs (911 police, ems, mechanic, taxi) and panic buttons (docs/DISPATCH.md)
name 'orp-dispatch'
version '0.1.0'
author 'Steel Hull Studio'
description 'Dispatch: players and resources call a job, everyone of that job on duty sees the call with distance and direction'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

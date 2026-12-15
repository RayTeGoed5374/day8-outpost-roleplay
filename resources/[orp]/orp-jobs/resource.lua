-- orp-jobs: work for the public jobs: deliveries for truckers, buyers for gathering jobs, job lockers (docs/JOBS.md)
name 'orp-jobs'
version '0.1.0'
author 'Steel Hull Studio'
description 'Work jobs: trucker deliveries paid by distance, buyers for wood, ore and crops, supply lockers for jobs such as mechanics'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
content_scripts { 'content/*.lua' }
server_scripts { 'server/*.lua' }

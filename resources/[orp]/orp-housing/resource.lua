-- orp-housing: houses and rooms to rent or buy, keys, rent and eviction (docs/HOUSING.md)
name 'orp-housing'
version '0.1.1'
author 'Steel Hull Studio'
description 'Housing: rent or buy houses, motel rooms and apartments at real POIs, give keys, rent from the bank, eviction after missed rent'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

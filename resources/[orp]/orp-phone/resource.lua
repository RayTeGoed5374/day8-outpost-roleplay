name 'orp-phone'
version '0.1.3'
author 'Steel Hull Studio'
description 'qb-phone style NUI smartphone: Bank transfers, SMS messages, 911 Services dispatch and City Feed'
game_version '3.5'

dependencies { 'orp-core' }
config 'config.lua'
ui_page 'ui/index.html'
server_scripts { 'server/*.lua' }
client_scripts { 'client/*.lua' }
files { 'ui/*' }

name 'orp-licences'
version '0.1.0'
author 'Steel Hull Studio'
description 'Exam centre: a theory exam in an NUI and a practical test along checkpoints give orp-core licences'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
ui_page 'ui/index.html'
server_scripts { 'server/*.lua' }
client_scripts { 'client/*.lua' }
files { 'ui/*', 'ui/fonts/*' }

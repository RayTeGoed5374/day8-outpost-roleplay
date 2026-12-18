name 'orp-chat'
version '0.1.3'
author 'Steel Hull Studio'
description 'Roleplay chat: local talk by distance, /me, /do, /ooc under character names, in an ORP chat window in place of the vanilla one'
game_version '3.5'

config 'config.lua'
ui_page 'html/index.html'
files { 'html/index.html', 'html/orp.css', 'html/style.css', 'html/app.js', 'html/fonts/*' }
dependencies { 'orp-core', 'orp-ui' }
client_scripts { 'client/*.lua' }
server_scripts { 'server/*.lua' }

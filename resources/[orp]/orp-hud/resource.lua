name 'orp-hud'
version '0.2.0'
author 'Steel Hull Studio'
description 'The ORP HUD: cash, bank, job and duty, with money changes'
game_version '3.5'

ui_page 'html/index.html'
files { 'html/index.html', 'html/style.css', 'html/app.js' }
dependencies { 'orp-core', 'orp-ui' }
client_scripts { 'client/*.lua' }
server_scripts { 'server/*.lua' }

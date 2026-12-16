name 'orp-chat'
version '0.1.0'
author 'Steel Hull Studio'
description 'Chat in the ORP style in place of the vanilla chat window: T to type, history, fading lines, server colours'
game_version '3.5'

config 'config.lua'
ui_page 'html/index.html'
files { 'html/index.html', 'html/style.css', 'html/app.js' }
dependencies { 'orp-ui' }
client_scripts { 'client/*.lua' }

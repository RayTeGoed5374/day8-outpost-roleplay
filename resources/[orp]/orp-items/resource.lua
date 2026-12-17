name 'orp-items'
version '0.2.0'
author 'Steel Hull Studio'
description 'Outpost Roleplay items and recipes: the whole of both, defined in Lua'
game_version '3.5'
content_scripts { 'content/items/*.lua', 'content/recipes/*.lua' }
owns_config { 'items', 'recipes' }

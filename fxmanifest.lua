fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'reluctant-elevators'
author 'Reluctant'
description 'Simple config-driven elevators built on ox_lib'
version '1.0.0'

shared_script '@ox_lib/init.lua'

client_script 'client.lua'

ui_page 'web/index.html'

files {
    'config.lua',
    'web/index.html',
    'web/style.css',
    'web/script.js',
    'web/sound.mp3'
}

dependency 'ox_lib'

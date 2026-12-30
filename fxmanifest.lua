fx_version 'cerulean'
game 'gta5'

name 'fonts'
description 'NYRA-I fonts'
version '1.0.0'

dependencies {
    'ox_lib',
}

shared_scripts {
    '@ox_lib/init.lua',
}

client_scripts {
    '@core/client/init.lua',
    'client/main.lua',
}

files {
    'config/client.lua',
    'web/*',
    'licenses/*',
}

lua54 'yes'
use_experimental_fxv2_oal 'yes'

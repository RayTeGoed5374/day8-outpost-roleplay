-- orp-billing: invoices from jobs to players, paid into the job's account (docs/BILLING.md)
name 'orp-billing'
version '0.1.0'
author 'Steel Hull Studio'
description 'Billing: EMS, mechanics and taxi drivers on duty send invoices; players pay them from the bank into the job account'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
server_scripts { 'server/*.lua' }

-- The cargo crate truckers carry from the depot to a destination. It has no other use and no value at
-- traders, so the only way to earn with it is a delivery.
Item('orpCargoCrate', {
    extends = 'resourceRockSmall',
    name = { en = 'Cargo crate', nl = 'Vrachtkist' },
    description = { en = 'A sealed crate for a delivery. Bring it to the destination of your route (/route).',
                    nl = 'Een verzegelde kist voor een levering. Breng hem naar de bestemming van je route (/route).' },
    tags = 'orpCargo',
    properties = { CustomIcon = 'cntCardboardBox', Stacknumber = 10, EconomicValue = 0, SellableToTrader = false },
})

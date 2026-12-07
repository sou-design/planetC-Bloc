testing
canProtectZones
	^ self isRanger and: [ turn = 'ranger' and: [ locked not ] ]
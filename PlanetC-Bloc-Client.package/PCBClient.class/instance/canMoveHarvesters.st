testing
canMoveHarvesters
	^ self isHousehold and: [ turn = 'households' and: [ locked not ] ]
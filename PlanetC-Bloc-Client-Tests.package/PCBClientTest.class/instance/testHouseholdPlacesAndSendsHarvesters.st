tests
testHouseholdPlacesAndSendsHarvesters
	self startAs: 'Household'.
	self startTurn: 'households' round: 1.
	self assert: client canMoveHarvesters.
	client clickOnCell: (client cellNumbered: 3).
	client clickOnCell: (client cellNumbered: 3).
	client clickOnCell: (client cellNumbered: 8).
	self assert: ((client cellNumbered: 3) countOf: client me) equals: 2.
	self assert: client harvestersAtHome equals: 1.
	client sendChoice.
	self assert: connection sent last equals: (Dictionary newFrom: {
		'type' -> 'move'.
		'harvesterCells' -> { 3. 3. 8. nil } }).
	self assert: client isLocked.
	self deny: client canMoveHarvesters
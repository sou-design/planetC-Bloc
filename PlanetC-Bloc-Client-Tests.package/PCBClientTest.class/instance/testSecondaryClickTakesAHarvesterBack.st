tests
testSecondaryClickTakesAHarvesterBack
	self startAs: 'Household'.
	self startTurn: 'households' round: 1.
	client clickOnCell: (client cellNumbered: 5).
	client clickOnCell: (client cellNumbered: 5).
	client secondaryClickOnCell: (client cellNumbered: 5).
	self assert: ((client cellNumbered: 5) countOf: client me) equals: 1.
	self assert: client harvestersAtHome equals: 3
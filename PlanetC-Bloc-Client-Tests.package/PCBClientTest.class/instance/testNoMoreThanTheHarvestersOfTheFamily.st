tests
testNoMoreThanTheHarvestersOfTheFamily
	self startAs: 'Household'.
	self startTurn: 'households' round: 1.
	5 timesRepeat: [ client clickOnCell: (client cellNumbered: 1) ].
	self assert: ((client cellNumbered: 1) countOf: client me) equals: 4
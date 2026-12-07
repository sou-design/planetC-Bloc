tests
testHouseholdCannotPlaceDuringTheRangerTurn
	self startAs: 'Household'.
	self startTurn: 'ranger' round: 2.
	client clickOnCell: (client cellNumbered: 1).
	self assert: ((client cellNumbered: 1) countOf: client me) equals: 0.
	self deny: client canSend
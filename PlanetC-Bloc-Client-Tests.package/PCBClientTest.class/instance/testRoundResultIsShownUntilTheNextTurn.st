tests
testRoundResultIsShownUntilTheNextTurn
	self startAs: 'Household'.
	client handle: (self message: 'roundResult' with: { 'round' -> 1. 'gain' -> 5. 'total' -> 5. 'harvesters' -> #() }).
	self assert: (client roundResult at: 'gain') equals: 5.
	self startTurn: 'ranger' round: 2.
	self assert: client roundResult isNil
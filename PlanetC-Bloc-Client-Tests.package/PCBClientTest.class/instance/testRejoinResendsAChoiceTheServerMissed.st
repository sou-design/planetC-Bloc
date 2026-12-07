tests
testRejoinResendsAChoiceTheServerMissed
	self startAs: 'Household'.
	self startTurn: 'households' round: 1.
	client clickOnCell: (client cellNumbered: 2).
	client sendChoice.
	client handle: (self stateWith: {
		'phase' -> 'householdsTurn'.
		'round' -> 1.
		'turn' -> 'households'.
		'secondsLeft' -> 30.
		'submitted' -> false }).
	self assert: connection sent size equals: 2.
	self assert: (connection sent last at: 'type') equals: 'move'.
	self assert: client isLocked
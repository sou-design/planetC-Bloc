tests
testRejoinDuringASubmittedTurnStaysLocked
	client handle: (self stateWith: {
		'phase' -> 'householdsTurn'.
		'round' -> 2.
		'turn' -> 'households'.
		'secondsLeft' -> 40.
		'submitted' -> true }).
	self assert: client isPlaying.
	self assert: client round equals: 2.
	self assert: client isLocked.
	self assert: client secondsLeft > 30
tests
testGameOverHidesTheBoard
	self startAs: 'Household'.
	client handle: (self message: 'gameOver' with: { 'session' -> 2. 'rounds' -> 1. 'families' -> #(). 'ranger' -> #() }).
	self deny: client showsBoard.
	self assert: client statusText equals: 'Game over'
tests
testGameStartedShowsTheBoard
	self startAs: 'Household'.
	self assert: client isPlaying.
	self assert: client isHousehold.
	self assert: client roleText equals: 'alice - Household'
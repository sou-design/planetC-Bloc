handlers
handleSessionStarted: aDictionary
	charts := nil.
	round := nil.
	lastAction := nil.
	self resetSelections.
	self unlock.
	finalResults := nil.
	showRoundResult := false.
	self
		pauseTurns: 'Session ' , (aDictionary at: 'session') printString
		text: 'Same role and family, new board. Waiting for the game master to start round 1...'
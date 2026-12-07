handlers
handleRoundEnded: aDictionary
	locked := true.
	self
		pauseTurns: 'Round ' , (aDictionary at: 'round') printString , ' is over'
		text: 'Look at your harvest and the newborn birds. Waiting for the game master...'
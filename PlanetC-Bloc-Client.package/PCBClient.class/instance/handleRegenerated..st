handlers
handleRegenerated: aDictionary
	locked := true.
	self
		pauseTurns: 'Round ' , (aDictionary at: 'round') printString , ': biomass regeneration'
		text: 'Look at the new biomass on the grid. Waiting for the game master...'
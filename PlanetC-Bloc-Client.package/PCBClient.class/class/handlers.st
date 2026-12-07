accessing
handlers
	^ Dictionary newFrom: {
		CMGameRegisteredOutput type -> #handleRegistered:.
		CMGameStartedOutput type -> #handleGameStarted:.
		'round' -> #handleRound:.
		'turn' -> #handleTurn:.
		'turnEnded' -> #handleTurnEnded:.
		'roundEnded' -> #handleRoundEnded:.
		'regenerated' -> #handleRegenerated:.
		'roundResult' -> #handleRoundResult:.
		'state' -> #handleState:.
		'charts' -> #handleCharts:.
		'sessionStarted' -> #handleSessionStarted:.
		'gameOver' -> #handleGameOver:.
		'biomass' -> #handleBiomass:.
		'birds' -> #handleBirds:.
		'showBirds' -> #handleShowBirds:.
		'protection' -> #handleProtection:.
		'harvesters' -> #handleHarvesters:.
		'rejected' -> #handleRejected:.
		'replaced' -> #handleReplaced:.
		'error' -> #handleError: }
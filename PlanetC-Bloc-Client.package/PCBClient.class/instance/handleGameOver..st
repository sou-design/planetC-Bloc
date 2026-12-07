handlers
handleGameOver: aDictionary
	locked := true.
	(aDictionary at: 'session' ifAbsent: [ 2 ]) = 1
		ifTrue: [ self pauseTurns: 'Session 1 is over' text: 'Here are your results. Session 2 will start soon.' ]
		ifFalse: [ self pauseTurns: 'Game over' text: 'The game is over. Thank you for playing!' ].
	showRoundResult := false.
	finalResults := aDictionary
handlers
handleRound: aDictionary
	| newRound |
	newRound := (aDictionary at: 'round') ~= round.
	round := aDictionary at: 'round'.
	finalResults := nil.
	newRound ifFalse: [ ^ self ].
	lastAction := nil.
	self resetSelections.
	self unlock.
	round > 1
		ifTrue: [ self pauseTurns: 'Round ' , round printString text: 'The game master will start the round.' ]
		ifFalse: [ self pauseTurns: nil text: nil ]
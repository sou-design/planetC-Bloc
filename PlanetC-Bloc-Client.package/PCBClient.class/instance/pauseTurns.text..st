turns
pauseTurns: aStatusString text: anInstructionsString
	self stopCountdown.
	turn := nil.
	self refreshProtection.
	self updateTexts.
	aStatusString ifNotNil: [ statusText := aStatusString ].
	anInstructionsString ifNotNil: [ instructionsText := anInstructionsString ]
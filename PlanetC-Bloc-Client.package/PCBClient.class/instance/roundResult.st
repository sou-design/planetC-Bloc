accessing
roundResult
	^ showRoundResult
		ifTrue: [ roundResult ]
		ifFalse: [ nil ]
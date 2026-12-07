turns
updateTexts
	statusText := round
		ifNil: [ '' ]
		ifNotNil: [
			'Round ' , round printString , (turn = 'ranger'
				ifTrue: [ ' - Ranger''s turn' ]
				ifFalse: [ turn = 'households' ifTrue: [ ' - Household''s turn' ] ifFalse: [ '' ] ]) ].
	instructionsText := self defaultInstructions
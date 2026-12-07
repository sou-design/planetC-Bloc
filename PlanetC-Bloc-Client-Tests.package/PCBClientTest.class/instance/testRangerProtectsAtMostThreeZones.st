tests
testRangerProtectsAtMostThreeZones
	self startAs: 'Ranger'.
	self startTurn: 'ranger' round: 2.
	#( 1 2 3 4 ) do: [ :id | client clickOnCell: (client cellNumbered: id) ].
	self assert: client protectedSelection asArray equals: #( 1 2 3 ).
	self assert: (client cellNumbered: 3) isProtected.
	self deny: (client cellNumbered: 4) isProtected.
	client clickOnCell: (client cellNumbered: 2).
	self deny: (client cellNumbered: 2) isProtected.
	client sendChoice.
	self assert: connection sent last equals: (Dictionary newFrom: {
		'type' -> 'protect'.
		'cells' -> #( 1 3 ) })
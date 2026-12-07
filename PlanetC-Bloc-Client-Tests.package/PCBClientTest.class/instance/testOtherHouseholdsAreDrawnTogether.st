tests
testOtherHouseholdsAreDrawnTogether
	self startAs: 'Ranger'.
	client handle: (self message: 'harvesters' with: { 'values' -> ((1 to: 20) collect: [ :i |
		i = 6
			ifTrue: [ {
				Dictionary newFrom: { 'household' -> 'bob'. 'count' -> 2 }.
				Dictionary newFrom: { 'household' -> 'carol'. 'count' -> 3 } } ]
			ifFalse: [ #() ] ]) }).
	self assert: ((client cellNumbered: 6) countOf: client others) equals: 5.
	self assert: (client cellNumbered: 6) householdsHere equals: { client others }
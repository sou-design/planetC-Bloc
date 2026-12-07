tests
testResultsAreTables
	self start: 'Household' turn: 'households'.
	client handle: (Dictionary newFrom: {
		'type' -> 'charts'.
		'rounds' -> 2.
		'families' -> { Dictionary newFrom: { 'name' -> 'alice'. 'gains' -> #( 3 4 ). 'total' -> 7. 'harvesters' -> #() } }.
		'ranger' -> { Dictionary newFrom: { 'round' -> 1. 'protected' -> #( 1 7 ). 'newborns' -> 2 } } }).
	element refresh.
	self assert: ((element resultBox children select: [ :each | each class = PCBTableElement ]) size) equals: 2
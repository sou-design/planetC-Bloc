helpers
stateWith: someAssociations
	| state |
	state := Dictionary newFrom: {
		'type' -> 'state'.
		'role' -> 'Household'.
		'phase' -> 'ready'.
		'harvesterCount' -> 4.
		'round' -> 0.
		'turn' -> ''.
		'secondsLeft' -> 0.
		'submitted' -> false.
		'biomass' -> (Array new: 20 withAll: 1).
		'birds' -> ((1 to: 20) collect: [ :i | Dictionary newFrom: { 'adults' -> 0. 'newborns' -> 0 } ]).
		'protection' -> (Array new: 20 withAll: false).
		'harvesters' -> ((1 to: 20) collect: [ :i | Dictionary newFrom: { 'mine' -> 0. 'others' -> 0 } ]) }.
	someAssociations do: [ :each | state at: each key put: each value ].
	^ state
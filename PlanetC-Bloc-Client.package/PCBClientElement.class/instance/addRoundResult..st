results
addRoundResult: aDictionary
	| round members table sum |
	round := aDictionary at: 'round' ifAbsent: [ 0 ].
	resultBox addChild: (BlTextElement new
		text: (self boldText: 'Round ' , round printString , ': your family harvested ' , (aDictionary at: 'gain' ifAbsent: [ 0 ]) printString size: 22 color: Color black);
		yourself).
	resultBox addChild: (BlTextElement new
		text: (self text: 'Total since the start: ' , (aDictionary at: 'total' ifAbsent: [ 0 ]) printString size: 18);
		yourself).
	members := aDictionary at: 'harvesters' ifAbsent: [ #() ].
	members ifEmpty: [ ^ self ].
	table := PCBTableElement headers: { 'MEMBER'. 'ROUND ' , round printString }.
	sum := 0.
	members do: [ :each |
		| gain |
		gain := each at: 'gain' ifAbsent: [ 0 ].
		sum := sum + gain.
		table addMemberRow: { each at: 'name' ifAbsent: [ '' ]. gain } ].
	table addFamilyRow: { 'Family'. sum }.
	resultBox addChild: table
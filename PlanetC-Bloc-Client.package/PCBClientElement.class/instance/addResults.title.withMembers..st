results
addResults: aDictionary title: aString withMembers: aBoolean
	"aDictionary: the 'results' / 'charts' / 'gameOver' message of PCGame>>resultsMessage"

	| rounds families table rangerRounds ranger |
	rounds := aDictionary at: 'rounds' ifAbsent: [ 0 ].
	families := aDictionary at: 'families' ifAbsent: [ #() ].
	resultBox addChild: (BlTextElement new
		text: (self boldText: aString size: 24 color: Color black);
		yourself).
	resultBox addChild: (BlTextElement new
		text: (self boldText: 'Households' size: 16 color: (Color fromHexString: '2F6B4F'));
		yourself).
	table := PCBTableElement headers: { 'FAMILY' } , ((1 to: rounds) collect: [ :i | 'R' , i printString ]) , { 'TOTAL' }.
	families do: [ :family |
		table
			addFamilyRow: { family at: 'name' ifAbsent: [ '' ] } , (family at: 'gains' ifAbsent: [ #() ]) asArray , { family at: 'total' ifAbsent: [ 0 ] }
			highlighted: (family at: 'name' ifAbsent: [ '' ]) = client name.
		aBoolean ifTrue: [
			(family at: 'harvesters' ifAbsent: [ #() ]) do: [ :harvester |
				table addMemberRow: { '   ' , (harvester at: 'name' ifAbsent: [ '' ]) } , (harvester at: 'gains' ifAbsent: [ #() ]) asArray , { harvester at: 'total' ifAbsent: [ 0 ] } ] ] ].
	resultBox addChild: table.
	rangerRounds := aDictionary at: 'ranger' ifAbsent: [ #() ].
	rangerRounds ifEmpty: [ ^ self ].
	resultBox addChild: (BlTextElement new
		text: (self boldText: 'Ranger' size: 16 color: (Color fromHexString: '2F6B4F'));
		yourself).
	ranger := (PCBTableElement new columnWidth: 150; yourself)
		headers: #( 'ROUND' 'PROTECTED ZONES' 'NEWBORN BIRDS' );
		yourself.
	rangerRounds do: [ :each |
		| zones |
		zones := (each at: 'protected' ifAbsent: [ #() ]) collect: [ :id | PCBClient cellName: id ].
		ranger addMemberRow: {
			each at: 'round' ifAbsent: [ '' ].
			zones isEmpty ifTrue: [ '-' ] ifFalse: [ ', ' join: zones ].
			each at: 'newborns' ifAbsent: [ 0 ] } ].
	resultBox addChild: ranger
building
addCell: anObject kind: aKind highlighted: aBoolean
	"aKind: #header, #family or #member"

	| rope cell |
	rope := (anObject isString
		ifTrue: [ anObject ]
		ifFalse: [ anObject ifNil: [ '-' ] ifNotNil: [ :o | o printString ] ]) asRopedText.
	aKind = #header ifTrue: [ rope fontSize: 13; bold; foreground: Color gray ].
	aKind = #family ifTrue: [ rope fontSize: 16; bold ].
	aKind = #member ifTrue: [ rope fontSize: 14 ].
	cell := BlTextElement new
		text: rope;
		padding: (BlInsets top: 6 left: 12 bottom: 6 right: 12);
		constraintsDo: [ :c | c horizontal exact: columnWidth ];
		yourself.
	aBoolean ifTrue: [ cell background: ((Color fromHexString: '2A78D6') alpha: 0.15) ].
	self addChild: cell
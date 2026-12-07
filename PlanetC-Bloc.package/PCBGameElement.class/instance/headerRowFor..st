as yet unclassified
headerRowFor: roundIndexes
	| texts |
	texts := OrderedCollection new.
	texts add: 'Family'.
	roundIndexes do: [ :i | texts add: 'Round ' , i printString ].
	game isOver ifTrue: [ texts add: 'Total' ].
	^ self rowWithTexts: texts bold: true indent: 0
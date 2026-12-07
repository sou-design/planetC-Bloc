updating
updateText
	| focused rope |
	focused := self isFocused.
	self border: (BlBorder
		paint: (Color fromHexString: (focused ifTrue: [ '2F6B4F' ] ifFalse: [ 'BDB5A3' ]))
		width: (focused ifTrue: [ 2 ] ifFalse: [ 1 ])).
	rope := (text isEmpty and: [ focused not ])
		ifTrue: [ placeholder asRopedText foreground: Color gray; yourself ]
		ifFalse: [ (text , (focused ifTrue: [ '|' ] ifFalse: [ '' ])) asRopedText ].
	textElement text: (rope fontSize: 16; yourself)
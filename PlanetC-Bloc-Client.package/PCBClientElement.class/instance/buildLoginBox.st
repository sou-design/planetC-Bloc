building
buildLoginBox
	| form |
	loginBox := self column.
	loginBox addChild: self title.
	loginBox addChild: (BlTextElement new
		text: (self text: 'Enter your name to join' size: 18);
		yourself).
	nameField := PCBTextFieldElement new
		placeholder: 'e.g. alice';
		whenAcceptedDo: [ :aString | client join: aString ];
		yourself.
	nameField constraintsDo: [ :c | c linear vertical alignCenter ].
	form := self row.
	form addChild: nameField.
	form addChild: ((PCBButtonElement label: 'Join' action: [ client join: nameField text ])
		constraintsDo: [ :c | c linear vertical alignCenter ];
		yourself).
	loginBox addChild: form.
	^ loginBox
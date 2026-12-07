initialization
initialize
	super initialize.
	text := ''.
	placeholder := ''.
	maxSize := 24.
	acceptAction := [ :aString | ].
	textElement := BlTextElement new.
	textElement preventMouseEvents.
	self
		layout: BlLinearLayout horizontal;
		padding: (BlInsets top: 9 left: 12 bottom: 9 right: 12);
		geometry: (BlRoundedRectangleGeometry cornerRadius: 7);
		background: Color white;
		constraintsDo: [ :c |
			c horizontal exact: 260.
			c vertical fitContent ].
	self addChild: textElement.
	self addEventHandlerOn: BlPrimaryClickEvent do: [ :anEvent |
		anEvent consumed: true.
		self requestFocus ].
	self addEventHandlerOn: BlFocusEvent do: [ :anEvent | self updateText ].
	self addEventHandlerOn: BlBlurEvent do: [ :anEvent | self updateText ].
	self addEventHandlerOn: BlTextInputEvent do: [ :anEvent |
		anEvent consumed: true.
		self insert: anEvent text ].
	self addEventHandlerOn: BlKeyDownEvent do: [ :anEvent | self keyDown: anEvent ].
	self updateText
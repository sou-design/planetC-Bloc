building
buildGameBox
	| header spacer titles content |
	gameBox := self column.

	titles := BlElement new
		layout: (BlLinearLayout vertical cellSpacing: 6; yourself);
		constraintsDo: [ :c |
			c horizontal fitContent.
			c vertical fitContent ];
		yourself.
	titles addChild: self title.
	roleLabel := BlTextElement new.
	titles addChild: roleLabel.
	spacer := BlElement new
		constraintsDo: [ :c |
			c horizontal matchParent.
			c vertical exact: 1.
			c linear weight: 1 ];
		yourself.
	timerLabel := BlTextElement new.
	timerLabel constraintsDo: [ :c | c linear vertical alignCenter ].
	actionButton := PCBButtonElement label: '' action: [ client sendChoice ].
	actionButton constraintsDo: [ :c | c linear vertical alignCenter ].
	header := BlElement new
		layout: (BlLinearLayout horizontal cellSpacing: 16; yourself);
		constraintsDo: [ :c |
			c horizontal matchParent.
			c vertical fitContent ];
		yourself.
	header addChildren: { titles. spacer. timerLabel. actionButton }.
	gameBox addChild: header.

	statusLabel := BlTextElement new.
	instructionsLabel := BlTextElement new.
	trayLabel := BlTextElement new.
	gameBox addChildren: { statusLabel. instructionsLabel. trayLabel }.

	board := BlElement new
		layout: (BlGridLayout horizontal columnCount: PCBClient columns; cellSpacing: 6; yourself);
		constraintsDo: [ :c |
			c horizontal fitContent.
			c vertical fitContent ];
		yourself.
	cellElements := client cells collect: [ :cell |
		(PCBCellElement on: cell)
			addEventHandler: (PCBCellEventListener game: self);
			yourself ].
	board addChildren: cellElements.
	resultBox := BlElement new
		layout: (BlLinearLayout vertical cellSpacing: 4; yourself);
		padding: (BlInsets all: 10);
		constraintsDo: [ :c |
			c horizontal fitContent. 
			c vertical fitContent ];
		yourself.
	content := BlElement new
		layout: (BlLinearLayout horizontal cellSpacing: 24; yourself);
		margin: (BlInsets top: 6);
		constraintsDo: [ :c |
			c horizontal fitContent.
			c vertical fitContent ];
		yourself.
		
	chart := self buildChart.
	chart constraintsDo: [ :c |
		c horizontal exact: 400.
		c vertical exact: 300 ].
	content addChildren: { board. resultBox. chart }.
	gameBox addChild: content.
	^ gameBox
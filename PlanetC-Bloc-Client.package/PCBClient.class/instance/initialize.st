initialization
initialize
	super initialize.
	url := 'ws://localhost:8080/ws'.
	view := #login.
	connected := false.
	announcer := Announcer new.
	deferBlock := [ :aBlock | aBlock value ].
	me := PCBHousehold new
		index: 1;
		color: (Color fromHexString: '2A78D6');
		yourself.
	others := PCBHousehold new
		index: 2;
		color: Color black;
		yourself.
	cells := (1 to: self class columns * self class rows) collect: [ :id |
		PCBClientCell new
			id: id;
			row: id - 1 // self class columns + 1;
			column: id - 1 \\ self class columns + 1;
			yourself ].
	serverCounts := Array new: cells size withAll: 0 -> 0.
	serverProtection := Array new: cells size withAll: false.
	placement := Array new: self class defaultHarvesterCount.
	protectedSelection := OrderedCollection new.
	locked := false.
	birdsVisible := false.
	showRoundResult := false.
	statusText := ''.
	instructionsText := ''.
	notice := ''.
	noticeIsError := false
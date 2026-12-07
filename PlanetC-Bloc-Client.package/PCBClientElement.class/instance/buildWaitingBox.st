building
buildWaitingBox
	waitingBox := self column.
	waitingBox addChild: self title.
	waitingLabel := BlTextElement new.
	waitingBox addChild: waitingLabel.
	waitingBox addChild: ((PCBButtonElement label: 'Not you? Change name' action: [ client leave ])
		background: (Color fromHexString: '8A8A8A');
		yourself).
	^ waitingBox
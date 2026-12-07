accessing
secondsLeft
	turnEndsAt ifNil: [ ^ nil ].
	^ (turnEndsAt - DateAndTime now) asSeconds max: 0
handlers
handleGameStarted: aDictionary
	role := (self payloadOf: aDictionary) at: 'role' ifAbsent: [ role ].
	view := #game.
	self updateTexts
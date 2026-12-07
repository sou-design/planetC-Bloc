updating
refreshGame
	roleLabel text: (self text: client roleText size: 18).
	timerLabel text: (self boldText: client timerText size: 24 color: Color black).
	actionButton
		label: client actionLabel;
		visibility: (self visibleIf: client canSend).
	statusLabel text: (self boldText: client statusText size: 16 color: (Color fromHexString: '555555')).
	instructionsLabel text: (self text: client instructionsText size: 16).
	trayLabel
		text: (self text: client trayText size: 14);
		visibility: (self visibleIf: client canMoveHarvesters).
	board visibility: (self visibleIf: client showsBoard).
	cellElements do: [ :each | each showBirds: client showsBirds ].
	self refreshResults
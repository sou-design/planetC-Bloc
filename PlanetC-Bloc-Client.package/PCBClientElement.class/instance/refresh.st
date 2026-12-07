updating
refresh
	loginBox visibility: (self visibleIf: client isLoggingIn).
	waitingBox visibility: (self visibleIf: client isWaiting).
	gameBox visibility: (self visibleIf: client isPlaying).
	bannerLabel
		text: (self boldText: 'Connection lost. Reconnecting...' size: 16 color: (Color fromHexString: 'B00020'));
		visibility: (self visibleIf: (client isLoggingIn not and: [ client isConnected not ])).
	noticeLabel text: (self
		boldText: client notice
		size: 16
		color: (Color fromHexString: (client noticeIsError ifTrue: [ 'B00020' ] ifFalse: [ '006400' ]))).
	waitingLabel text: (self text: client waitingText size: 18).
	client isPlaying ifTrue: [ self refreshGame ].
	self refreshTitle
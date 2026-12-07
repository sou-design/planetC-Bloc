turns
startCountdown: seconds
	turnEndsAt := DateAndTime now + (seconds max: 0) seconds.
	self updateTexts
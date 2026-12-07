event handling
keyDown: anEvent
	anEvent key = KeyboardKey backspace ifTrue: [
		anEvent consumed: true.
		^ self text: text allButLast ].
	(self isEnterKey: anEvent key) ifTrue: [
		anEvent consumed: true.
		self accept ]
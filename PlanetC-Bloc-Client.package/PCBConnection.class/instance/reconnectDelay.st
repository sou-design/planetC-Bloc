settings
reconnectDelay
	^ attempts = 0
		ifTrue: [ 300 ]
		ifFalse: [ 1000 * attempts min: 5000 ]
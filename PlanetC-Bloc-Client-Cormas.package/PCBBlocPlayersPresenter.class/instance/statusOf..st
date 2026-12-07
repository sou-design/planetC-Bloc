private
statusOf: anElement
	| client |
	client := anElement client.
	anElement isAttachedToSceneGraph ifFalse: [ ^ 'closed' ].
	client isLoggingIn ifTrue: [ ^ 'connecting' ].
	client isConnected ifFalse: [ ^ 'reconnecting' ].
	client isWaiting ifTrue: [ ^ 'waiting for the start' ].
	^ 'playing (' , client role asString , ')'
private
serverRoleOf: anElement
	| client |
	game server isRunning ifFalse: [ ^ '(server stopped)' ].
	client := game server clients
		detect: [ :each | each name = anElement client name ]
		ifNone: [ ^ '(not connected)' ].
	^ client role roleName
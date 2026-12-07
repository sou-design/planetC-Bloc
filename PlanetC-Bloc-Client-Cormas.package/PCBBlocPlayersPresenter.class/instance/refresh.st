updating
refresh
	playersTable items: players asArray.
	game server isRunning
		ifTrue: [ self inform: 'Players will connect to ' , self serverUrl ]
		ifFalse: [ self inform: 'Connect the server in the "Game server" tab first' ]